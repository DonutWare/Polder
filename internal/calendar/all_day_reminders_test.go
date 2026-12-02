package calendar

import (
	"context"
	"slices"
	"testing"
	"time"
)

func TestCalendarAllDayReminderSettings(t *testing.T) {
	ctx := context.Background()
	service, _, owner := newTestService(t, Options{})
	c, err := service.DefaultCalendar(ctx, owner)
	if err != nil {
		t.Fatal(err)
	}
	if c, err = service.Get(ctx, owner, c.ID); err != nil {
		t.Fatal(err)
	}
	if c.AllDayReminders == nil || len(c.AllDayReminders) != 0 {
		t.Fatalf("a fresh calendar has no all-day reminders, got %v", c.AllDayReminders)
	}

	offsets := []int{9 * 60, -15 * 60, 9 * 60}
	updated, err := service.Update(ctx, owner, c.ID, CalendarChange{AllDayReminders: &offsets})
	if err != nil {
		t.Fatal(err)
	}
	if want := []int{-15 * 60, 9 * 60}; !slices.Equal(updated.AllDayReminders, want) {
		t.Fatalf("all-day reminders = %v, want %v", updated.AllDayReminders, want)
	}
	if updated.Notify != true {
		t.Fatal("changing all-day reminders keeps the owner's reminders on")
	}

	tooEarly := []int{-29 * 24 * 60}
	if _, err := service.Update(ctx, owner, c.ID, CalendarChange{AllDayReminders: &tooEarly}); err == nil {
		t.Fatal("a reminder more than four weeks early is refused")
	}

	none := []int{}
	if updated, err = service.Update(ctx, owner, c.ID, CalendarChange{AllDayReminders: &none}); err != nil {
		t.Fatal(err)
	}
	if len(updated.AllDayReminders) != 0 {
		t.Fatalf("clearing leaves no all-day reminders, got %v", updated.AllDayReminders)
	}
}

func TestAllDayRemindersOverlayEveryAllDayEvent(t *testing.T) {
	ctx := context.Background()
	service, hub, owner := newTestService(t, Options{})
	c, err := service.DefaultCalendar(ctx, owner)
	if err != nil {
		t.Fatal(err)
	}
	day := time.Date(2030, 1, 7, 0, 0, 0, 0, time.UTC)
	ownOffset := -15 * 60
	for _, input := range []EventInput{
		{Summary: "Birthday", Start: day, End: day.AddDate(0, 0, 1), AllDay: true},
		{Summary: "Holiday", Start: day, End: day.AddDate(0, 0, 1), AllDay: true,
			Alarms: []Alarm{{Action: "DISPLAY", OffsetMinutes: &ownOffset}}},
		{Summary: "Meeting", Start: day.Add(9 * time.Hour), End: day.Add(10 * time.Hour)},
	} {
		if _, err := service.CreateEvent(ctx, owner, c.ID, input); err != nil {
			t.Fatal(err)
		}
	}
	offsets := []int{-15 * 60}
	if _, err := service.Update(ctx, owner, c.ID, CalendarChange{AllDayReminders: &offsets}); err != nil {
		t.Fatal(err)
	}

	dayBefore := day.Add(-15 * time.Hour)
	if err := service.FireReminders(ctx, dayBefore.Add(-time.Minute), dayBefore.Add(time.Minute)); err != nil {
		t.Fatal(err)
	}
	if err := service.FireReminders(ctx, dayBefore.Add(-time.Minute), dayBefore.Add(time.Minute)); err != nil {
		t.Fatal(err)
	}
	var summaries []string
	for _, event := range hub.reminders() {
		summaries = append(summaries, event.Reminder.Summary)
		if !event.Reminder.TriggerAt.Equal(dayBefore) || !event.Reminder.AllDay {
			t.Fatalf("reminder %+v", event.Reminder)
		}
	}
	slices.Sort(summaries)
	if want := []string{"Birthday", "Holiday"}; !slices.Equal(summaries, want) {
		t.Fatalf("all-day events reminded once each, timed ones not: got %v", summaries)
	}
}
