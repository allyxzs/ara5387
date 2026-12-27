# Command-line demo for ARA 5387 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5387"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5387.summary(lang)
puts Ara5387.privacy_note(lang)
puts
puts "== Ideas =="
Ara5387::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5387.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5387.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5387.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5387::Task.new("venue", true), Ara5387::Task.new("cake")]
guests = [Ara5387::Guest.new("Ana", 1, true), Ara5387::Guest.new("Bob", 1)]
moments = [Ara5387::Moment.new("19:00", "arrival"), Ara5387::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5387.tasks_done(tasks)}/#{tasks.size} (#{Ara5387.progress(Ara5387.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5387.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5387.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5387.budget_share(195.5, guests.size)}"
puts Ara5387.retrospective(moments, lang)
puts Ara5387.welcome("Allyson", lang)
