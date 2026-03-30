require 'minitest/autorun'
require_relative '../src/main'
require_relative '../test/payment_interface_test'

class CreditCardPaymentTest < Minitest::Test
  include PaymentInterfaceTest

  def setup
    @payment_object = CreditCardPayment.new
  end

  def test_output_format
    assert_output("クレカで5000円支払いました\n") do
      @payment_object.pay(5000)
    end
  end
end

class PayPayPaymentTest < Minitest::Test
  include PaymentInterfaceTest

  def setup
    @payment_object = PayPayPayment.new
  end

  def test_output_format
    assert_output("PayPayで4000円支払いました\n") do
      @payment_object.pay(4000)
    end
  end
end
