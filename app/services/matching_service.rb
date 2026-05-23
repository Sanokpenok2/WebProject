class MatchingService
  Result = Struct.new(:profile, :score, :common_games, :reasons, keyword_init: true) do
    delegate :user, :nickname, :age, :gender, :country, :language, :voice_chat,
             :playstyle, :bio, :avatar_color, :initials, :game_profiles, to: :profile
  end

  def initialize(current_profile, candidate_scope, filters = {})
    @current   = current_profile
    @candidates = candidate_scope
    @filters    = filters || {}
  end

  def call
    my_game_ids = @current.game_profiles.pluck(:game_id)
    my_games_by_id = @current.game_profiles.index_by(&:game_id)

    @candidates
      .map { |profile| build_result(profile, my_game_ids, my_games_by_id) }
      .reject { |result| result.score.zero? && my_game_ids.any? && @filters[:game_id].blank? }
      .sort_by { |result| [-result.score, -result.common_games.size, result.profile.id] }
  end

  private

  def build_result(profile, my_game_ids, my_games_by_id)
    common_game_ids = profile.game_profiles.map(&:game_id) & my_game_ids
    reasons = []
    score = 0

    common_game_profiles = profile.game_profiles.select { |gp| common_game_ids.include?(gp.game_id) }
    if common_game_profiles.any?
      score += 40 + common_game_profiles.size * 10
      reasons << "Общих игр: #{common_game_profiles.size}"
    end

    common_game_profiles.each do |their_gp|
      mine = my_games_by_id[their_gp.game_id]
      if mine && mine.rank.present? && mine.rank == their_gp.rank
        score += 8
        reasons << "Совпал ранг в #{their_gp.game.name}"
      end
      if mine && mine.role.present? && mine.role == their_gp.role
        score += 5
      end
    end

    if @current.language.present? && profile.language == @current.language
      score += 15
      reasons << "Общий язык"
    end

    if @current.country.present? && profile.country == @current.country
      score += 10
      reasons << "Из одной страны"
    end

    if @current.playstyle.present? && profile.playstyle == @current.playstyle
      score += 10
      reasons << "Похожий стиль игры"
    end

    if @current.voice_chat && profile.voice_chat
      score += 8
      reasons << "Оба готовы к голосу"
    end

    if @current.age.present? && profile.age.present? && (profile.age - @current.age).abs <= 3
      score += 6
      reasons << "Близкий возраст"
    end

    Result.new(
      profile: profile,
      score: score,
      common_games: common_game_profiles,
      reasons: reasons.first(4)
    )
  end
end
