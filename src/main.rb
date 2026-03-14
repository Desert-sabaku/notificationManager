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
