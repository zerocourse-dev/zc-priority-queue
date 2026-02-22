# Priority Queue Task Scheduler

A ZeroCourse project for Course 2.2: Trees and Priority Queues (Week 1).

## What You'll Build

Implement a `PriorityQueue` class backed by a min-heap. Use it to schedule tasks by priority with these methods:

| Method | Description |
|--------|-------------|
| `initialize(&compare)` | Create an empty heap with optional custom comparator |
| `add_task(task)` | Insert a task and maintain heap order |
| `next_task` | Remove and return the highest-priority task |
| `peek` | Return the highest-priority task without removing it |
| `update_priority(name, new_priority)` | Find a task by name and change its priority |
| `size` | Return the number of tasks |
| `empty?` | Check if the queue is empty |
| `to_sorted_array` | Return all tasks sorted by priority (non-destructive) |
| `simulate(task_count, seed:)` | Run a deterministic task scheduling simulation |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/priority_queue.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `size` and `empty?` — they're one-liners that everything else depends on.
- Then implement the private helpers: `parent_index`, `left_child_index`, `right_child_index`, `swap`.
- Next, implement `add_task` with `sift_up`, then `peek` (just return the root).
- Then `next_task` with `sift_down` — this is the trickiest part.
- `update_priority` combines a linear search with sift up/down.
- `to_sorted_array` should clone the heap so it doesn't destroy the original.
- `simulate` ties it all together — create random tasks and process them.

## Heap Refresher

A **min-heap** is a complete binary tree stored in an array where every parent is smaller than its children:

- Parent of index `i`: `(i - 1) / 2`
- Left child of index `i`: `2 * i + 1`
- Right child of index `i`: `2 * i + 2`

**Sift up**: After inserting at the end, swap with parent until heap property is restored.
**Sift down**: After removing the root (replace with last element), swap with the smallest child until heap property is restored.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "next_task"   # Run only specific tests
```
