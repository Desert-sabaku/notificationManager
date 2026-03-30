module PaymentInterfaceTest
  def test_responds_to_send
    assert_respond_to @payment_object, :pay
  end
end
