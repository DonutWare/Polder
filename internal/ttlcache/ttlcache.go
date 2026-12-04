// Package ttlcache keeps a bounded number of values in memory, each until it expires, dropping
// the least recently used first when full.
package ttlcache

import (
	"container/list"
	"sync"
	"time"
)

type entry[T any] struct {
	key     string
	value   T
	expires time.Time
}

type Cache[T any] struct {
	mu      sync.Mutex
	limit   int
	entries map[string]*list.Element
	recency *list.List
}

func New[T any](limit int) *Cache[T] {
	return &Cache[T]{limit: limit, entries: map[string]*list.Element{}, recency: list.New()}
}

func (c *Cache[T]) Get(key string, now time.Time) (T, bool) {
	c.mu.Lock()
	defer c.mu.Unlock()
	var zero T
	element, ok := c.entries[key]
	if !ok {
		return zero, false
	}
	stored := element.Value.(entry[T])
	if now.After(stored.expires) {
		c.recency.Remove(element)
		delete(c.entries, key)
		return zero, false
	}
	c.recency.MoveToFront(element)
	return stored.value, true
}

func (c *Cache[T]) Put(key string, value T, expires time.Time) {
	c.mu.Lock()
	defer c.mu.Unlock()
	stored := entry[T]{key: key, value: value, expires: expires}
	if element, ok := c.entries[key]; ok {
		element.Value = stored
		c.recency.MoveToFront(element)
		return
	}
	c.entries[key] = c.recency.PushFront(stored)
	for c.recency.Len() > c.limit {
		oldest := c.recency.Back()
		c.recency.Remove(oldest)
		delete(c.entries, oldest.Value.(entry[T]).key)
	}
}
