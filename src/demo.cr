# Command-line demo for ARA 5507 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5507"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5507.summary(lang)
puts Ara5507.privacy_note(lang)
puts
puts "== Ideas =="
Ara5507::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5507.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5507.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5507.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5507::Task.new("venue", true), Ara5507::Task.new("cake")]
guests = [Ara5507::Guest.new("Ana", 1, true), Ara5507::Guest.new("Bob", 1)]
moments = [Ara5507::Moment.new("19:00", "arrival"), Ara5507::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5507.tasks_done(tasks)}/#{tasks.size} (#{Ara5507.progress(Ara5507.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5507.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5507.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5507.budget_share(195.5, guests.size)}"
puts Ara5507.retrospective(moments, lang)
puts Ara5507.welcome("Allyson", lang)
