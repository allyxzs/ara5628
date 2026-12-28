# Command-line demo for ARA 5628 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5628"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5628.summary(lang)
puts Ara5628.privacy_note(lang)
puts
puts "== Ideas =="
Ara5628::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5628.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5628.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5628.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5628::Task.new("venue", true), Ara5628::Task.new("cake")]
guests = [Ara5628::Guest.new("Ana", 1, true), Ara5628::Guest.new("Bob", 1)]
moments = [Ara5628::Moment.new("19:00", "arrival"), Ara5628::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5628.tasks_done(tasks)}/#{tasks.size} (#{Ara5628.progress(Ara5628.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5628.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5628.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5628.budget_share(195.5, guests.size)}"
puts Ara5628.retrospective(moments, lang)
puts Ara5628.welcome("Allyson", lang)
