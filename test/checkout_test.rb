require 'minitest/autorun'
require 'minitest/mock'
require_relative '../src/main'

class CheckoutTest < Minitest::Test
  def test_execute_calls_pay
    payment = Minitest::Mock.new
    payment.expect(:pay, nil, [5000])

    checkout = Checkout.new(payment)
    checkout.execute(5000)

    payment.verify
  end

  def test_credit_card_payment_integration
    checkout = Checkout.new(CreditCardPayment.new)

    assert_output("クレカで5000円支払いました\n") do
      checkout.execute(5000)
    end
  end

  def test_paypay_payment_integration
    checkout = Checkout.new(PayPayPayment.new)

    assert_output("PayPayで4000円支払いました\n") do
      checkout.execute(4000)
    end
  end

  def test_invalid_payment_object
    checkout = Checkout.new(Object.new)

    assert_raises(NoMethodError) do
      checkout.execute(1000)
    end
  end
end
