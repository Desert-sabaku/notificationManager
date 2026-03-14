# Duck Typing （応用的な使い方）

運用を考えると、オブジェクトを関数に渡すのがすべてなんですが、もうちょい面白い使い方ができるはずです。

```rb
# Rubyの例：配列の中に全く異なるクラスのオブジェクトを混ぜて格納する
senders = [EmailSender.new, SlackSender.new, MockSender.new]

# 配列をループして、すべてに同じ命令を出す
senders.each do |sender|
  sender.send("一斉通知です！") 
end
```
