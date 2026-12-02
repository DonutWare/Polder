package calendar

import (
	"context"
	"encoding/json"
	"slices"
	"strconv"
	"strings"
	"time"

	"github.com/emersion/go-ical"

	"polder-server/internal/apperr"
)

const (
	maxAllDayReminders     = 5
	earliestAllDayReminder = -28 * 24 * 60
	latestAllDayReminder   = 24*60 - 1
)

// normalizeAllDayReminders checks the reminders a user adds to every all-day event of a calendar: offsets in minutes from the start of the
// event's day, from four weeks before up to the last minute of the day itself.
func normalizeAllDayReminders(offsets []int) ([]int, error) {
	normalized := slices.Clone(offsets)
	slices.Sort(normalized)
	normalized = slices.Compact(normalized)
	if len(normalized) > maxAllDayReminders {
		return nil, apperr.Invalid("a calendar has at most %d reminders for all-day events", maxAllDayReminders)
	}
	for _, offset := range normalized {
		if offset < earliestAllDayReminder || offset > latestAllDayReminder {
			return nil, apperr.Invalid("a reminder for all-day events lies within four weeks before the day")
		}
	}
	if normalized == nil {
		normalized = []int{}
	}
	return normalized, nil
}

func encodeReminderOffsets(offsets []int) any {
	if offsets == nil {
		return nil
	}
	encoded, _ := json.Marshal(offsets)
	return string(encoded)
}

func decodeReminderOffsets(encoded string) []int {
	offsets := []int{}
	if err := json.Unmarshal([]byte(encoded), &offsets); err != nil {
		logger.Warn("ignore unreadable all-day reminders of a calendar", "error", err)
		return []int{}
	}
	return offsets
}

// AllDayReminderChoices maps each user who picked any to the reminders they add to every all-day event of the calendar.
func (s *Store) AllDayReminderChoices(ctx context.Context, calendarID int64) (map[int64][]int, error) {
	rows, err := s.db.QueryContext(ctx,
		`SELECT user_id, all_day_reminders FROM calendar_user_settings WHERE calendar_id = $1 AND all_day_reminders IS NOT NULL`,
		calendarID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	choices := map[int64][]int{}
	for rows.Next() {
		var userID int64
		var encoded string
		if err := rows.Scan(&userID, &encoded); err != nil {
			return nil, err
		}
		if offsets := decodeReminderOffsets(encoded); len(offsets) > 0 {
			choices[userID] = offsets
		}
	}
	return choices, rows.Err()
}

// allDayTriggersBetween lays the calendar-wide reminders over the all-day occurrences of the event, skipping any that
// coincide with one of the event's own reminders. They only ever apply to all-day occurrences, so an event that stops
// being all-day loses them.
func (r *Resource) allDayTriggersBetween(from, to time.Time, offsets []int, own []Trigger) ([]Trigger, error) {
	occurrences, err := r.Occurrences(from.Add(-alarmLookaround), to.Add(alarmLookaround))
	if err != nil {
		return nil, err
	}
	taken := map[[2]int64]bool{}
	for _, trigger := range own {
		taken[[2]int64{trigger.Occurrence.Start.Unix(), trigger.At.Unix()}] = true
	}
	var triggers []Trigger
	for _, occurrence := range occurrences {
		if !occurrence.AllDay || strings.EqualFold(propText(occurrence.Component, ical.PropStatus), "CANCELLED") {
			continue
		}
		for _, offset := range offsets {
			at := occurrence.Start.Add(time.Duration(offset) * time.Minute)
			if at.Before(from) || !at.Before(to) || taken[[2]int64{occurrence.Start.Unix(), at.Unix()}] {
				continue
			}
			triggers = append(triggers, Trigger{At: at, Key: "all-day:" + strconv.Itoa(offset), Occurrence: occurrence})
		}
	}
	return triggers, nil
}
