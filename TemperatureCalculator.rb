def celsius_to_fahrenheit(celsius)
  celsius * 1.8 + 32
end

def fahrenheit_to_celsius(fahrenheit)
  (fahrenheit - 32) * (5.0 / 9.0)
end

puts "Temperature converter"
puts "1. Celsius to Fahrenheit"
puts "2. Fahrenheit to Celsius"
puts "0. Exit"

loop do
  print "Enter choice: "
  input = $stdin.gets
  break unless input

  choice = Integer(input.strip, 10, exception: false)
  break if choice == 0
  abort "Choose 0, 1, or 2." unless choice == 1 || choice == 2

  from, to = choice == 1 ? %w[°C °F] : %w[°F °C]
  print "Enter a temperature in #{from}: "
  value = Float($stdin.gets.to_s.strip, exception: false)
  abort "Enter a finite temperature, such as -12.5." unless value&.finite?

  result = choice == 1 ? celsius_to_fahrenheit(value) : fahrenheit_to_celsius(value)
  abort "The converted temperature is outside the numerical range." unless result.finite?

  puts format("%.2f %s = %.2f %s", value, from, result, to)
end
