# Command-line demo for ARA 5484 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5484"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5484.summary(lang)
puts Ara5484.privacy_note(lang)
puts
puts "== Ideas =="
Ara5484::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5484.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5484.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5484.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5484::Task.new("venue", true), Ara5484::Task.new("cake")]
guests = [Ara5484::Guest.new("Ana", 1, true), Ara5484::Guest.new("Bob", 1)]
moments = [Ara5484::Moment.new("19:00", "arrival"), Ara5484::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5484.tasks_done(tasks)}/#{tasks.size} (#{Ara5484.progress(Ara5484.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5484.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5484.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5484.budget_share(195.5, guests.size)}"
puts Ara5484.retrospective(moments, lang)
puts Ara5484.welcome("Allyson", lang)
