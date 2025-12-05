class Timer
  def self.time(name = "Block")
    start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    yield
    end_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    puts "[#{name}] Час: #{(end_time - start_time).round(6)} сек."
  end
end
-- ДЕМОНСТРАЦІЯ  --
# Збільшуємо навантаження в 10 разів
Timer.time("10 мільйонів чисел") do
  (1..10_000_000).map { |x| x * x }.sum
end

# Або робимо "важку" операцію (перетворення на текст)
Timer.time("Робота з текстом (повільно)") do
  (1..1_000_000).map { |x| x.to_s }.length
end