def fibonacci_series(length)
  current = 0
  following = 1
  Array.new(length) do
    term = current
    current, following = following, current + following
    term
  end
end

print "Enter the number of Fibonacci terms: "
length = Integer($stdin.gets.to_s.strip, 10, exception: false)
abort "Enter an integer from 0 to 1000." unless length && (0..1000).cover?(length)

sequence = fibonacci_series(length).join(", ")
puts "Fibonacci series: #{sequence}".rstrip
