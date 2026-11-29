require "open3"
require "rbconfig"

ROOT = File.expand_path("..", __dir__)

def assert_case(script, input, outputs: [], error: nil, &extra_check)
  stdout, stderr, result = Open3.capture3(RbConfig.ruby, File.join(ROOT, script), stdin_data: input)
  expected_status = error ? 1 : 0
  raise "#{script}: expected exit #{expected_status}, got #{result.exitstatus} (#{stderr.strip})" unless result.exitstatus == expected_status

  if error
    raise "#{script}: expected an error matching #{error.inspect}, got #{stderr.inspect}" unless stderr.match?(error)
  else
    raise "#{script}: unexpected stderr: #{stderr.inspect}" unless stderr.empty?
    outputs.each do |output|
      raise "#{script}: expected #{output.inspect} in #{stdout.inspect}" unless stdout.match?(output)
    end
  end

  extra_check.call(stdout) if extra_check
end

cases = [
  ["CurrencyConverter.rb", "100\nusd\neur\n", [/85\.00 EUR/]],
  ["CurrencyConverter.rb", "0.10\nUSD\nEUR\n", [/0\.09 EUR/]],
  ["CurrencyConverter.rb", "1.25\n gbp \nGBP\n", [/1\.25 GBP/]],
  ["CurrencyConverter.rb", "-1.01\nUSD\nINR\n", [/-75\.63 INR/]],
  ["CurrencyConverter.rb", "oops\nUSD\nEUR\n", [], /decimal amount/i],
  ["CurrencyConverter.rb", "1\nUSD\nJPY\n", [], /unsupported currency/i],
  ["CurrencyConverter.rb", "1\nUSD\n", [], /unsupported currency/i],
  ["EvenOdd.rb", "3 -2 0 1 -7\n", [/Even numbers: -2 0/, /Odd numbers: 3 1 -7/]],
  ["EvenOdd.rb", "2 4\n", [/Even numbers: 2 4/, /No odd numbers/]],
  ["EvenOdd.rb", "2 oops 5\n", [], /integers/i],
  ["EvenOdd.rb", "\n", [], /integers/i],
  ["FactorialCalculator.rb", "0\n", [/Factorial of 0 is 1\./]],
  ["FactorialCalculator.rb", "5\n", [/Factorial of 5 is 120\./]],
  ["FactorialCalculator.rb", "1000\n", [/Factorial of 1000 is #{(1..1000).reduce(1, :*)}\./]],
  ["FactorialCalculator.rb", "-1\n", [], /0 to 1000/],
  ["FactorialCalculator.rb", "1001\n", [], /0 to 1000/],
  ["FactorialCalculator.rb", "oops\n", [], /integer/i],
  ["FibonacciSeries.rb", "0\n", [/Fibonacci series:\s*\z/]],
  ["FibonacciSeries.rb", "1\n", [/Fibonacci series: 0\s*\z/]],
  ["FibonacciSeries.rb", "7\n", [/Fibonacci series: 0, 1, 1, 2, 3, 5, 8\s*\z/]],
  ["FibonacciSeries.rb", "-2\n", [], /0 to 1000/],
  ["FibonacciSeries.rb", "1001\n", [], /0 to 1000/],
  ["MultiplicationTable.rb", "0\n", [], /1 to 100/],
  ["MultiplicationTable.rb", "-2\n", [], /1 to 100/],
  ["MultiplicationTable.rb", "101\n", [], /1 to 100/],
  ["MultiplicationTable.rb", "two\n", [], /integer/i],
  ["PalindromeChecker.rb", "A man, a plan, a canal: Panama!\n", [/is a palindrome/]],
  ["PalindromeChecker.rb", "Ruby\n", [/is not a palindrome/]],
  ["PalindromeChecker.rb", "Été\n", [/is a palindrome/]],
  ["PalindromeChecker.rb", " ... \n", [], /letter or number/i],
  ["PalindromeChecker.rb", "\n", [], /letter or number/i],
  ["TemperatureCalculator.rb", "1\n-12.5\n2\n98.6\n0\n", [/-12\.50 °C = 9\.50 °F/, /98\.60 °F = 37\.00 °C/]],
  ["TemperatureCalculator.rb", "1\n0\n", [/0\.00 °C = 32\.00 °F/]],
  ["TemperatureCalculator.rb", "5\n", [], /choose 0, 1, or 2/i],
  ["TemperatureCalculator.rb", "2\nice\n", [], /finite temperature/i],
  ["WordCount.rb", "Hello, Ruby!\n\nwell-known don't\n", [/Word count is 4/]],
  ["WordCount.rb", "One,two\tthree\n", [/Word count is 3/]],
  ["WordCount.rb", "...\n!\n", [/Word count is 0/]],
  ["WordCount.rb", "", [/Word count is 0/]]
]

cases.each do |script, input, outputs, error|
  assert_case(script, input, outputs: outputs, error: error)
end

assert_case("MultiplicationTable.rb", "2\n", outputs: [/1 \* 10 = 10/, /2 \* 10 = 20/]) do |stdout|
  raise "Expected banks of ten rows for exactly two bases" unless stdout.scan(/^\d+ \* \d+ = -?\d+$/).length == 20
end

puts "#{cases.length + 1} CLI checks passed across all eight exercises."
