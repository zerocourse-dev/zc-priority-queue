# frozen_string_literal: true

RSpec.describe PriorityQueue do
  let(:task_a) { PriorityQueue::Task.new(name: "Deploy", priority: 1, deadline: 10, created_at: 0) }
  let(:task_b) { PriorityQueue::Task.new(name: "Test", priority: 3, deadline: 5, created_at: 1) }
  let(:task_c) { PriorityQueue::Task.new(name: "Review", priority: 2, deadline: 8, created_at: 2) }
  let(:task_d) { PriorityQueue::Task.new(name: "Build", priority: 5, deadline: 20, created_at: 3) }
  let(:task_e) { PriorityQueue::Task.new(name: "Plan", priority: 4, deadline: 15, created_at: 4) }

  describe "#initialize" do
    it "creates an empty priority queue" do
      pq = PriorityQueue.new
      expect(pq.size).to eq(0)
      expect(pq.empty?).to be true
    end

    it "accepts a custom comparator block" do
      pq = PriorityQueue.new { |a, b| a.deadline < b.deadline }
      pq.add_task(task_a)  # deadline 10
      pq.add_task(task_b)  # deadline 5
      expect(pq.peek.name).to eq("Test")
    end

    it "defaults to min-heap by priority" do
      pq = PriorityQueue.new
      pq.add_task(task_b)  # priority 3
      pq.add_task(task_a)  # priority 1
      expect(pq.peek.name).to eq("Deploy")
    end
  end

  describe "#add_task" do
    it "adds a task to the queue" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      expect(pq.size).to eq(1)
    end

    it "maintains min-heap order after multiple inserts" do
      pq = PriorityQueue.new
      pq.add_task(task_d)  # priority 5
      pq.add_task(task_b)  # priority 3
      pq.add_task(task_a)  # priority 1
      expect(pq.peek.name).to eq("Deploy")
    end

    it "returns self for chaining" do
      pq = PriorityQueue.new
      result = pq.add_task(task_a)
      expect(result).to be(pq)
    end

    it "handles adding many tasks" do
      pq = PriorityQueue.new
      tasks = (1..20).map { |i| PriorityQueue::Task.new(name: "Task#{i}", priority: 21 - i, deadline: 50, created_at: i) }
      tasks.each { |t| pq.add_task(t) }
      expect(pq.size).to eq(20)
      expect(pq.peek.priority).to eq(1)
    end
  end

  describe "#peek" do
    it "returns nil for an empty queue" do
      pq = PriorityQueue.new
      expect(pq.peek).to be_nil
    end

    it "returns the highest-priority task without removing it" do
      pq = PriorityQueue.new
      pq.add_task(task_b)
      pq.add_task(task_a)
      expect(pq.peek.name).to eq("Deploy")
      expect(pq.size).to eq(2)
    end

    it "still returns the root after repeated peeks" do
      pq = PriorityQueue.new
      pq.add_task(task_c)
      3.times { expect(pq.peek.name).to eq("Review") }
      expect(pq.size).to eq(1)
    end
  end

  describe "#next_task" do
    it "returns nil for an empty queue" do
      pq = PriorityQueue.new
      expect(pq.next_task).to be_nil
    end

    it "removes and returns the highest-priority task" do
      pq = PriorityQueue.new
      pq.add_task(task_b)
      pq.add_task(task_a)
      result = pq.next_task
      expect(result.name).to eq("Deploy")
      expect(pq.size).to eq(1)
    end

    it "returns tasks in priority order" do
      pq = PriorityQueue.new
      [task_d, task_b, task_a, task_e, task_c].each { |t| pq.add_task(t) }
      names = 5.times.map { pq.next_task.name }
      expect(names).to eq(%w[Deploy Review Test Plan Build])
    end

    it "works correctly after removing the single element" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      pq.next_task
      expect(pq.empty?).to be true
      expect(pq.next_task).to be_nil
    end

    it "maintains heap property after multiple removals" do
      pq = PriorityQueue.new
      tasks = (1..10).map { |i| PriorityQueue::Task.new(name: "T#{i}", priority: i, deadline: 50, created_at: i) }
      tasks.shuffle.each { |t| pq.add_task(t) }
      priorities = 10.times.map { pq.next_task.priority }
      expect(priorities).to eq((1..10).to_a)
    end
  end

  describe "#update_priority" do
    it "updates the priority of an existing task" do
      pq = PriorityQueue.new
      pq.add_task(task_a)  # priority 1
      pq.add_task(task_b)  # priority 3
      pq.update_priority("Test", 0)
      expect(pq.peek.name).to eq("Test")
    end

    it "returns true when the task is found" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      expect(pq.update_priority("Deploy", 10)).to be true
    end

    it "returns false when the task is not found" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      expect(pq.update_priority("Missing", 10)).to be false
    end

    it "sifts down when priority is increased (made less urgent)" do
      pq = PriorityQueue.new
      [task_a, task_c, task_b].each { |t| pq.add_task(t) }
      pq.update_priority("Deploy", 10)  # was 1, now 10
      expect(pq.peek.name).to eq("Review")  # priority 2
    end

    it "sifts up when priority is decreased (made more urgent)" do
      pq = PriorityQueue.new
      [task_a, task_c, task_d].each { |t| pq.add_task(t) }
      pq.update_priority("Build", 0)  # was 5, now 0
      expect(pq.peek.name).to eq("Build")
    end
  end

  describe "#size and #empty?" do
    it "tracks size through adds and removes" do
      pq = PriorityQueue.new
      expect(pq.size).to eq(0)
      pq.add_task(task_a)
      expect(pq.size).to eq(1)
      pq.add_task(task_b)
      expect(pq.size).to eq(2)
      pq.next_task
      expect(pq.size).to eq(1)
    end

    it "reports empty correctly" do
      pq = PriorityQueue.new
      expect(pq.empty?).to be true
      pq.add_task(task_a)
      expect(pq.empty?).to be false
      pq.next_task
      expect(pq.empty?).to be true
    end
  end

  describe "#to_sorted_array" do
    it "returns tasks sorted by priority" do
      pq = PriorityQueue.new
      [task_d, task_a, task_c].each { |t| pq.add_task(t) }
      sorted = pq.to_sorted_array
      expect(sorted.map(&:name)).to eq(%w[Deploy Review Build])
    end

    it "does not modify the original queue" do
      pq = PriorityQueue.new
      [task_b, task_a].each { |t| pq.add_task(t) }
      pq.to_sorted_array
      expect(pq.size).to eq(2)
      expect(pq.peek.name).to eq("Deploy")
    end

    it "returns an empty array for an empty queue" do
      pq = PriorityQueue.new
      expect(pq.to_sorted_array).to eq([])
    end
  end

  describe "heap correctness" do
    it "handles duplicate priorities" do
      pq = PriorityQueue.new
      t1 = PriorityQueue::Task.new(name: "A", priority: 3, deadline: 10, created_at: 0)
      t2 = PriorityQueue::Task.new(name: "B", priority: 3, deadline: 10, created_at: 1)
      t3 = PriorityQueue::Task.new(name: "C", priority: 3, deadline: 10, created_at: 2)
      [t1, t2, t3].each { |t| pq.add_task(t) }
      names = 3.times.map { pq.next_task.name }
      expect(names.sort).to eq(%w[A B C])
    end

    it "works with a max-heap comparator" do
      pq = PriorityQueue.new { |a, b| a.priority > b.priority }
      [task_a, task_b, task_d].each { |t| pq.add_task(t) }
      expect(pq.next_task.name).to eq("Build")  # priority 5 = highest
      expect(pq.next_task.name).to eq("Test")   # priority 3
      expect(pq.next_task.name).to eq("Deploy") # priority 1
    end

    it "maintains order through interleaved add and remove" do
      pq = PriorityQueue.new
      pq.add_task(task_d)  # priority 5
      pq.add_task(task_a)  # priority 1
      expect(pq.next_task.name).to eq("Deploy")
      pq.add_task(task_c)  # priority 2
      pq.add_task(task_b)  # priority 3
      expect(pq.next_task.name).to eq("Review")
      expect(pq.next_task.name).to eq("Test")
      expect(pq.next_task.name).to eq("Build")
    end
  end

  describe "edge cases" do
    it "handles a single task correctly" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      expect(pq.peek.name).to eq("Deploy")
      expect(pq.next_task.name).to eq("Deploy")
      expect(pq.empty?).to be true
    end

    it "add_task works after draining the queue" do
      pq = PriorityQueue.new
      pq.add_task(task_a)
      pq.next_task
      pq.add_task(task_b)
      expect(pq.size).to eq(1)
      expect(pq.peek.name).to eq("Test")
    end
  end

  describe "#simulate" do
    it "processes the correct number of tasks" do
      pq = PriorityQueue.new
      stats = pq.simulate(100)
      expect(stats[:total_processed]).to eq(100)
    end

    it "returns deterministic results with the same seed" do
      pq1 = PriorityQueue.new
      pq2 = PriorityQueue.new
      stats1 = pq1.simulate(50, seed: 123)
      stats2 = pq2.simulate(50, seed: 123)
      expect(stats1).to eq(stats2)
    end

    it "returns correct statistics structure" do
      pq = PriorityQueue.new
      stats = pq.simulate(200, seed: 42)
      expect(stats).to include(
        :total_processed,
        :average_wait_time,
        :max_wait_time,
        :deadline_violations,
        :average_priority
      )
      expect(stats[:total_processed]).to eq(200)
      expect(stats[:average_wait_time]).to be_a(Float)
      expect(stats[:max_wait_time]).to be_a(Integer)
      expect(stats[:deadline_violations]).to be_a(Integer).or be_a(Float)
      expect(stats[:average_priority]).to be_a(Float)
      expect(stats[:average_priority]).to be > 0
    end
  end
end
