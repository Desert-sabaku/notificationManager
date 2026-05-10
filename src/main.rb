class CreditCardPayment
  def pay(amount) = puts "クレカで#{amount}円支払いました"
end

class PayPayPayment
  def pay(amount) = puts "PayPayで#{amount}円支払いました"
end

class Checkout
  def initialize(payment)
    @payment = payment
  end

  def execute(amount) = @payment.pay(amount)
end
