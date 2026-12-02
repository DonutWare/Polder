-- +goose Up
ALTER TABLE calendar_user_settings ADD COLUMN all_day_reminders TEXT NULL;

-- +goose Down
ALTER TABLE calendar_user_settings DROP COLUMN all_day_reminders;
