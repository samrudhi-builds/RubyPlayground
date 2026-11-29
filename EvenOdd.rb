print "Enter integers separated by spaces: "
tokens = $stdin.gets.to_s.split
numbers = tokens.map { |token| Integer(token, 10, exception: false) }
abort "Enter one or more integers separated by spaces." if numbers.empty? || numbers.include?(nil)

even_numbers, odd_numbers = numbers.partition(&:even?)
puts(even_numbers.empty? ? "No even numbers entered." : "Even numbers: #{even_numbers.join(' ')}")
puts(odd_numbers.empty? ? "No odd numbers entered." : "Odd numbers: #{odd_numbers.join(' ')}")
