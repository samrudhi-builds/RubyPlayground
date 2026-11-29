def multiplication_table(last_base)
  (1..last_base).each do |base|
    (1..10).each do |multiplier|
      puts "#{base} * #{multiplier} = #{base * multiplier}"
    end
    puts if base < last_base
  end
end

print "Enter the highest base for the tables: "
last_base = Integer($stdin.gets.to_s.strip, 10, exception: false)
abort "Enter an integer from 1 to 100." unless last_base && (1..100).cover?(last_base)

puts "Multiplication tables from 1 to #{last_base}:"
multiplication_table(last_base)
