def word_count(text)
  text.scan(/[[:alnum:]]+(?:['’-][[:alnum:]]+)*/).length
end

puts "Enter text. End input with Ctrl+D, or Ctrl+Z then Enter on Windows."
puts "Word count is #{word_count($stdin.read)}"
