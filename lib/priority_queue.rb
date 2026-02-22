# frozen_string_literal: true

# Priority Queue Task Scheduler
#
# Implement a min-heap-based priority queue for task scheduling.
# Tasks have a name, priority (lower = higher urgency), and deadline.
# The queue supports adding, removing, peeking, and updating priorities.
#
# Hint: Start with size/empty?, then add_task + peek, then next_task,
# then update_priority, then to_sorted_array, and finally simulate.

class PriorityQueue
  # Pre-built Task class — do NOT modify
  Task = Struct.new(:name, :priority, :deadline, :created_at, keyword_init: true)

  # Initialize an empty priority queue.
  # Accepts an optional comparator block for custom ordering.
  # Default: min-heap by priority (lower priority number = higher urgency).
  #
  # @param compare [Proc] optional comparator — receives two Tasks, returns true
  #   if the first should be closer to the root than the second.
  #
  # Example:
  #   pq = PriorityQueue.new  # min-heap by priority
  #   pq = PriorityQueue.new { |a, b| a.deadline < b.deadline }  # min by deadline
  def initialize(&compare)
    raise NotImplementedError, "Implement initialize"
  end

  # Add a task to the queue and maintain heap order.
  #
  # @param task [Task] the task to insert
  # @return [PriorityQueue] self (for chaining)
  #
  # Example:
  #   pq.add_task(PriorityQueue::Task.new(name: "Deploy", priority: 1, deadline: 10))
  def add_task(task)
    raise NotImplementedError, "Implement add_task"
  end

  # Remove and return the highest-priority task (root of the heap).
  #
  # @return [Task, nil] the highest-priority task, or nil if empty
  #
  # Example:
  #   pq.next_task  #=> Task(name: "Deploy", priority: 1, ...)
  #   pq.next_task  #=> nil (if empty)
  def next_task
    raise NotImplementedError, "Implement next_task"
  end

  # Return the highest-priority task without removing it.
  #
  # @return [Task, nil] the root task, or nil if empty
  #
  # Example:
  #   pq.peek  #=> Task(name: "Deploy", priority: 1, ...)
  def peek
    raise NotImplementedError, "Implement peek"
  end

  # Update the priority of a task found by name.
  # After updating, restore heap order by sifting up or down.
  #
  # @param name [String] the task name to find
  # @param new_priority [Numeric] the new priority value
  # @return [Boolean] true if the task was found and updated, false otherwise
  #
  # Example:
  #   pq.update_priority("Deploy", 5)  #=> true
  #   pq.update_priority("Missing", 1) #=> false
  def update_priority(name, new_priority)
    raise NotImplementedError, "Implement update_priority"
  end

  # Return the number of tasks in the queue.
  #
  # @return [Integer]
  def size
    raise NotImplementedError, "Implement size"
  end

  # Check if the queue is empty.
  #
  # @return [Boolean]
  def empty?
    raise NotImplementedError, "Implement empty?"
  end

  # Return all tasks sorted by priority without modifying the queue.
  #
  # @return [Array<Task>] tasks in priority order
  #
  # Example:
  #   pq.to_sorted_array  #=> [Task(priority: 1), Task(priority: 3), Task(priority: 5)]
  def to_sorted_array
    raise NotImplementedError, "Implement to_sorted_array"
  end

  # Run a deterministic task scheduling simulation.
  # Uses a seeded random number generator to create tasks, then processes them.
  #
  # @param task_count [Integer] number of tasks to simulate
  # @param seed [Integer] random seed for deterministic results (default: 42)
  # @return [Hash] statistics about the simulation:
  #   {
  #     total_processed: Integer,
  #     average_wait_time: Float,
  #     max_wait_time: Integer,
  #     deadline_violations: Integer,
  #     average_priority: Float
  #   }
  #
  # Simulation rules:
  #   1. Create task_count tasks with random priorities (1-100) and deadlines (1-50)
  #   2. Each task's created_at is its creation order (0, 1, 2, ...)
  #   3. Process tasks in priority order (using next_task)
  #   4. Each task's wait_time = processing_order - created_at
  #   5. A deadline violation occurs when wait_time > deadline
  def simulate(task_count, seed: 42)
    raise NotImplementedError, "Implement simulate"
  end

  private

  # Sift the element at the given index up to maintain heap property.
  def sift_up(index)
    raise NotImplementedError, "Implement sift_up"
  end

  # Sift the element at the given index down to maintain heap property.
  def sift_down(index)
    raise NotImplementedError, "Implement sift_down"
  end

  # Swap two elements in the heap.
  def swap(i, j)
    raise NotImplementedError, "Implement swap"
  end

  # Return the parent index for the given index.
  def parent_index(index)
    raise NotImplementedError, "Implement parent_index"
  end

  # Return the left child index for the given index.
  def left_child_index(index)
    raise NotImplementedError, "Implement left_child_index"
  end

  # Return the right child index for the given index.
  def right_child_index(index)
    raise NotImplementedError, "Implement right_child_index"
  end
end
