puts "Seeding games..."

games_data = [
  { name: "Dota 2",                  slug: "dota-2",                  genre: "MOBA",         emoji: "🛡" },
  { name: "Counter-Strike 2",        slug: "cs2",                     genre: "FPS",          emoji: "🔫" },
  { name: "Valorant",                slug: "valorant",                genre: "Tactical FPS", emoji: "🎯" },
  { name: "League of Legends",       slug: "lol",                     genre: "MOBA",         emoji: "⚔" },
  { name: "Apex Legends",            slug: "apex",                    genre: "Battle Royale", emoji: "🪂" },
  { name: "Overwatch 2",             slug: "overwatch-2",             genre: "Hero Shooter", emoji: "🦾" },
  { name: "Fortnite",                slug: "fortnite",                genre: "Battle Royale", emoji: "🏗" },
  { name: "World of Warcraft",       slug: "wow",                     genre: "MMORPG",       emoji: "🐉" },
  { name: "Rainbow Six Siege",       slug: "r6s",                     genre: "Tactical FPS", emoji: "💣" },
  { name: "Minecraft",               slug: "minecraft",               genre: "Sandbox",      emoji: "🟩" },
  { name: "Rocket League",           slug: "rocket-league",           genre: "Sports",       emoji: "🚗" },
  { name: "PUBG: Battlegrounds",     slug: "pubg",                    genre: "Battle Royale", emoji: "🎒" }
]

games_data.each do |attrs|
  Game.find_or_create_by!(slug: attrs[:slug]) do |g|
    g.name  = attrs[:name]
    g.genre = attrs[:genre]
    g.emoji = attrs[:emoji]
  end
end

puts "Games: #{Game.count}"

if Rails.env.development? && User.count < 2
  puts "Seeding demo users..."

  demo_data = [
    { email: "alice@example.com",   nickname: "AliceTheBrave",  age: 22, country: "Россия", language: "Русский",  playstyle: "competitive", voice: true,  color: "#ec4899", games: [["valorant", "dps", "diamond", 18], ["overwatch-2", "support", "platinum", 8]] },
    { email: "bob@example.com",     nickname: "BobShooter",     age: 25, country: "Россия", language: "Русский",  playstyle: "hardcore",    voice: true,  color: "#10b981", games: [["cs2", "dps", "diamond", 25], ["valorant", "dps", "platinum", 10]] },
    { email: "carol@example.com",   nickname: "CarolHealz",     age: 27, country: "Беларусь", language: "Русский", playstyle: "casual",     voice: false, color: "#f59e0b", games: [["wow", "support", "gold", 6], ["lol", "support", "silver", 4]] },
    { email: "dmitry@example.com",  nickname: "Dmitry_Tank",    age: 30, country: "Россия", language: "Русский",  playstyle: "competitive", voice: true,  color: "#0ea5e9", games: [["overwatch-2", "tank", "diamond", 15], ["dota-2", "tank", "gold", 7]] },
    { email: "elena@example.com",   nickname: "ElenaSniper",    age: 21, country: "Украина", language: "Русский",  playstyle: "competitive", voice: true,  color: "#8b5cf6", games: [["valorant", "dps", "platinum", 12], ["apex", "dps", "gold", 9]] },
    { email: "felix@example.com",   nickname: "FelixBuilder",   age: 19, country: "Россия", language: "Русский",  playstyle: "casual",      voice: false, color: "#14b8a6", games: [["minecraft", "any", nil, 20], ["fortnite", "dps", "silver", 8]] },
    { email: "gleb@example.com",    nickname: "GlebTactic",     age: 28, country: "Казахстан", language: "Русский", playstyle: "hardcore",   voice: true,  color: "#ef4444", games: [["r6s", "fill", "diamond", 22], ["cs2", "dps", "gold", 6]] },
    { email: "irina@example.com",   nickname: "IrinaMystic",    age: 24, country: "Россия", language: "Русский",  playstyle: "role_play",   voice: false, color: "#6366f1", games: [["wow", "dps", "platinum", 12], ["lol", "dps", "gold", 5]] }
  ]

  demo_data.each do |data|
    user = User.find_or_initialize_by(email: data[:email])
    user.password = "password123"
    user.password_confirmation = "password123"
    user.save!

    profile = user.profile || user.build_profile
    profile.assign_attributes(
      nickname: data[:nickname],
      age: data[:age],
      gender: %w[male female other].sample,
      country: data[:country],
      language: data[:language],
      voice_chat: data[:voice],
      playstyle: data[:playstyle],
      avatar_color: data[:color],
      bio: "Привет! Я #{data[:nickname]}. Играю давно, ищу адекватную команду."
    )
    profile.save!

    data[:games].each do |slug, role, rank, hours|
      game = Game.find_by(slug: slug)
      next unless game

      gp = profile.game_profiles.find_or_initialize_by(game: game)
      gp.role = role
      gp.rank = rank
      gp.hours_per_week = hours
      gp.save!
    end
  end

  puts "Demo users: #{User.count}, profiles: #{Profile.count}, game_profiles: #{GameProfile.count}"
  puts "Логин: alice@example.com / bob@example.com / ... ; пароль: password123"
end
