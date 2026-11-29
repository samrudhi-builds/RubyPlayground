def factorial(number)
  (1..number).reduce(1, :*)
end

print "Enter a number to find its factorial: "
number = Integer($stdin.gets.to_s.strip, 10, exception: false)
abort "Enter an integer from 0 to 1000." unless number && (0..1000).cover?(number)

puts "Factorial of #{number} is #{factorial(number)}."
