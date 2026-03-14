require 'minitest/autorun'
require 'minitest/mock'
require_relative '../src/main'

class NotificationManagerTest < Minitest::Test
  def test_can_send_message
    sending = Minitest::Mock.new
    sending.expect(:send, nil, ['Hello'])

    manager = NotificationManager.new

    manager.notice(sending, 'Hello')

    sending.verify
  end
end
