class CurrencyConverter
  def initialize(exchange_rates)
    @exchange_rates = exchange_rates.transform_values { |rate| Rational(rate.to_s) }
  end

  def convert(amount, from_currency, to_currency)
    return amount if from_currency == to_currency

    rate = @exchange_rates[[from_currency, to_currency]]
    amount * rate if rate
  end
end

# Illustrative rates. Replace these values manually to change the examples.
exchange_rates = {
  %w[USD EUR] => "0.85",
  %w[USD GBP] => "0.75",
  %w[EUR USD] => "1.18",
  %w[GBP USD] => "1.33",
  %w[EUR GBP] => "0.88",
  %w[GBP EUR] => "1.14",
  %w[USD INR] => "74.88",
  %w[INR USD] => "0.0133",
  %w[EUR INR] => "85.08",
  %w[INR EUR] => "0.0118",
  %w[GBP INR] => "93.53",
  %w[INR GBP] => "0.0107"
}
currencies = %w[USD EUR GBP INR]

print "Enter the amount to convert: "
amount_text = $stdin.gets.to_s.strip
abort "Enter a decimal amount, such as 12.50." unless amount_text.match?(/\A[+-]?(?:\d+(?:\.\d*)?|\.\d+)\z/)

print "Enter the source currency: "
from_currency = $stdin.gets.to_s.strip.upcase
print "Enter the target currency: "
to_currency = $stdin.gets.to_s.strip.upcase
unless currencies.include?(from_currency) && currencies.include?(to_currency)
  abort "Unsupported currency. Choose USD, EUR, GBP, or INR."
end

converter = CurrencyConverter.new(exchange_rates)
result = converter.convert(Rational(amount_text), from_currency, to_currency)
abort "No sample rate for #{from_currency} to #{to_currency}." unless result

cents = (result * 100).round
whole, fraction = cents.abs.divmod(100)
sign = cents.negative? ? "-" : ""
formatted = format("%s%d.%02d", sign, whole, fraction)
puts "#{amount_text} #{from_currency} is equal to #{formatted} #{to_currency}."
