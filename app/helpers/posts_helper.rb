
module PostsHelper
  def status_badge(status)
    case status.to_s
    when "done"
      "bg-emerald-100 text-emerald-800 ring-emerald-200"
    else # in_progress
      "bg-amber-100 text-amber-800 ring-amber-200"
    end
  end

  def difficulty_badge(difficulty)
    case difficulty.to_s
    when "easy"
      "bg-sky-100 text-sky-800 ring-sky-200"
    when "normal"
      "bg-indigo-100 text-indigo-800 ring-indigo-200"
    when "hard"
      "bg-rose-100 text-rose-800 ring-rose-200"
    else # expert
      "bg-fuchsia-100 text-fuchsia-800 ring-fuchsia-200"
    end
  end

  def difficulty_label(difficulty)
    { "easy"=>"かんたん", "normal"=>"ふつう", "hard"=>"むずかしい", "expert"=>"鬼" }[difficulty.to_s] || difficulty.to_s
  end

  def status_label(status)
    status.to_s == "done" ? "完了" : "進行中"
  end

  # 難易度を 0..100 のゲージにする
  def difficulty_percent(difficulty)
    case difficulty.to_s
    when "easy" then 25
    when "normal" then 50
    when "hard" then 75
    else 100
    end
  end

  # 進捗メーター（簡易）：進行中=60 / 完了=100
  def status_percent(status)
    status.to_s == "done" ? 100 : 60
  end

  # 期限が近いほど色を変える（nilはグレー）
  def due_badge(due_on)
    return "bg-slate-100 text-slate-700 ring-slate-200" if due_on.blank?

    days = (due_on - Date.current).to_i
    if days < 0
      "bg-rose-100 text-rose-800 ring-rose-200" # 期限切れ
    elsif days <= 2
      "bg-amber-100 text-amber-800 ring-amber-200" # 直前
    else
      "bg-slate-100 text-slate-700 ring-slate-200"
    end
  end
end
