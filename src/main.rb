class EmailSender
  def send(message) = puts "[Email] メッセージ: #{message}を送信しました"
end

class SlackSender
  def send(message) = puts "[Slack] メッセージ: #{message}を送信しました"
end

class NotificationManager
  def notice(sender, message) = sender.send(message)
end
