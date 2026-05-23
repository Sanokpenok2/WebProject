module ApplicationHelper
  def nav_link_class(active)
    base = "rounded-lg px-3 py-1.5 text-sm font-medium transition"
    if active
      "#{base} bg-slate-800 text-white shadow-inner"
    else
      "#{base} text-slate-300 hover:bg-slate-800 hover:text-white"
    end
  end

  def flash_class(type)
    case type.to_s
    when "notice"
      "border-emerald-500/40 bg-emerald-500/10 text-emerald-100"
    when "alert", "error"
      "border-rose-500/40 bg-rose-500/10 text-rose-100"
    else
      "border-slate-700 bg-slate-800/60 text-slate-100"
    end
  end

  def rank_label(rank)
    return "—" if rank.blank?
    rank.to_s.capitalize
  end

  def role_label(role)
    return "—" if role.blank?
    {
      "support" => "Поддержка",
      "dps"     => "Урон",
      "tank"    => "Танк",
      "fill"    => "Гибкий",
      "any"     => "Любая роль"
    }.fetch(role, role.capitalize)
  end

  def playstyle_label(style)
    return "—" if style.blank?
    {
      "casual"      => "Казуально",
      "competitive" => "Соревновательно",
      "hardcore"    => "Хардкор",
      "role_play"   => "Ролевая игра"
    }.fetch(style, style.humanize)
  end

  def gender_label(gender)
    return "—" if gender.blank?
    { "male" => "Мужской", "female" => "Женский", "other" => "Другое" }.fetch(gender, gender)
  end

  def voice_label(value)
    value ? "Готов(а) к голосовому чату" : "Без голоса"
  end
end
