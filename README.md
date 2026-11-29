# RubyPlayground

Eight standalone Ruby exercises for practicing input handling, arithmetic, loops, and text processing. Run them with Ruby 3.4. No additional gems are required.

## Run an exercise

Open a terminal in the repository and run one of the commands below. Enter each value at its prompt unless the example says to put them on one line.

| Command | Example input | Example result |
| --- | --- | --- |
| `ruby CurrencyConverter.rb` | `100`, then `USD`, then `EUR` | `100 USD is equal to 85.00 EUR.` |
| `ruby EvenOdd.rb` | `3 -2 0 1` on one line | Even `-2 0`, odd `3 1` |
| `ruby FactorialCalculator.rb` | `5` | `Factorial of 5 is 120.` |
| `ruby FibonacciSeries.rb` | `7` | `Fibonacci series: 0, 1, 1, 2, 3, 5, 8` |
| `ruby MultiplicationTable.rb` | `2` | Tables for 1 and 2, ending with `2 * 10 = 20` |
| `ruby PalindromeChecker.rb` | `A man, a plan, a canal: Panama!` | The phrase is a palindrome. |
| `ruby TemperatureCalculator.rb` | `2`, then `98.6`, then `0` to exit | `98.60 °F = 37.00 °C` |
| `ruby WordCount.rb` | `Hello, Ruby!` and `well-known words` on separate lines, then end input | `Word count is 4` |

## Input rules

- **Currency converter.** Uses illustrative rates defined in `CurrencyConverter.rb` for USD, EUR, GBP, and INR. Edit the rate table to change them. Results round to two decimal places.
- **Even and odd numbers.** Accepts signed integers separated by whitespace. Zero is even.
- **Factorial.** Accepts integers from 0 to 1000. It multiplies iteratively, and 0! is 1.
- **Fibonacci.** The input is the number of terms, from 0 to 1000. Zero produces no terms and one produces `0`.
- **Multiplication tables.** Accepts a highest base from 1 to 100 and prints each base from 1 through that value, with multipliers from 1 to 10.
- **Palindrome.** Compares letters and numbers without regard to case. Text containing only spaces or punctuation is rejected.
- **Temperature.** Accepts decimal temperatures. Choose 0 or end input to exit the menu.
- **Word count.** Reads all lines from standard input. Press Ctrl+D to finish on macOS or Linux, or Ctrl+Z then Enter on Windows. Apostrophes and hyphens inside words keep the word together. Empty input counts as zero.

Invalid input produces an error on stderr and exits with status 1.

## Run the tests

```bash
ruby test/smoke_test.rb
```

The test runner starts each exercise as its own process and verifies output and exit status. [GitHub Actions](https://github.com/samrudhi-builds/RubyPlayground/actions) runs the same checks on Ruby 3.4.
