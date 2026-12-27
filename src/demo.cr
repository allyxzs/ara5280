# Command-line demo for ARA 5280 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5280"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5280.summary(lang)
puts Ara5280.privacy_note(lang)
puts
puts "== Ideas =="
Ara5280::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5280.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5280.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5280.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5280::Task.new("venue", true), Ara5280::Task.new("cake")]
guests = [Ara5280::Guest.new("Ana", 1, true), Ara5280::Guest.new("Bob", 1)]
moments = [Ara5280::Moment.new("19:00", "arrival"), Ara5280::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5280.tasks_done(tasks)}/#{tasks.size} (#{Ara5280.progress(Ara5280.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5280.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5280.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5280.budget_share(195.5, guests.size)}"
puts Ara5280.retrospective(moments, lang)
puts Ara5280.welcome("Allyson", lang)
