package ttlcache

import (
	"testing"
	"time"
)

func TestEvictsTheLeastRecentlyUsed(t *testing.T) {
	now := time.Now()
	later := now.Add(time.Hour)
	entries := New[int](2)
	entries.Put("a", 1, later)
	entries.Put("b", 2, later)
	entries.Get("a", now)
	entries.Put("c", 3, later)
	if _, ok := entries.Get("b", now); ok {
		t.Fatal("kept the least recently used entry")
	}
	if _, ok := entries.Get("a", now); !ok {
		t.Fatal("evicted a recently used entry")
	}
}

func TestForgetsExpiredValues(t *testing.T) {
	now := time.Now()
	entries := New[int](2)
	entries.Put("a", 1, now.Add(time.Minute))
	if _, ok := entries.Get("a", now.Add(2*time.Minute)); ok {
		t.Fatal("returned an expired value")
	}
}
