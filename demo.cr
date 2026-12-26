# Command-line demo for ARA 4443 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4443"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4443.summary(lang)
puts Ara4443.privacy_note(lang)
puts
puts "== Ideas =="
Ara4443::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4443.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4443.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4443.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4443::Task.new("venue", true), Ara4443::Task.new("cake")]
guests = [Ara4443::Guest.new("Ana", 1, true), Ara4443::Guest.new("Bob", 1)]
moments = [Ara4443::Moment.new("19:00", "arrival"), Ara4443::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4443.tasks_done(tasks)}/#{tasks.size} (#{Ara4443.progress(Ara4443.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4443.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4443.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4443.budget_share(195.5, guests.size)}"
puts Ara4443.retrospective(moments, lang)
puts Ara4443.welcome("Allyson", lang)
