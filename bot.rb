require "discordrb"
require "net/http"
require "json"

token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])

bot.message(content: "!hej") do |event|
  event.respond("Hej #{event.user.name}!")
end

bot.message(content: "!hejdå") do |event|
  event.respond("Hejdå #{event.user.name}!")
end

bot.message(starts_with: "!hund") do |event|
  if event.content === "!hund"
    begin body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random")) 
      data = JSON.parse(body)
      event.respond(data["message"])
    rescue SocketError, Exception
      event.respond("Jag får inte tag på hundarna just nu <:psyduckworry:1565045777988976730>")
    end
  end

  if event.content.include? "!hund "
    dogbreed = event.content.reverse.chomp("!hund ".reverse).reverse
    begin body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{dogbreed}/images/random"))
      data = JSON.parse(body)
      if data.has_value?("error")
         event.respond("Jag får inte tag på hundarna just nu. Testa skriv in hundrasen på ett annat sätt eller testa med en annan ras <:psyduckworry:1565045777988976730>")
      else
        event.respond(data["message"])
      end
    rescue SocketError, Exception
      event.respond("Jag får inte tag på hundarna just nu <:psyduckworry:1565045777988976730>")
    end
  end
end

puts Socket::ResolutionError.superclass
bot.run