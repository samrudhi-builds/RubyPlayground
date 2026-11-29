print "Enter text to check: "
input = $stdin.gets.to_s.chomp
normalized = input.downcase.gsub(/[^[:alnum:]]/, "")
abort "Enter text containing at least one letter or number." if normalized.empty?

if normalized == normalized.reverse
  puts "#{input} is a palindrome."
else
  puts "#{input} is not a palindrome."
end
