class EmailSender
  def send(message) = puts "[Email] メッセージ: #{message}を送信しました"
end

class SlackSender
  def send(message) = puts "[Slack] メッセージ: #{message}を送信しました"
end

class NotificationManager
  def initialize(sender)
    @sender = sender
  end

  def notice(message) = @sender.send(message)
end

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
