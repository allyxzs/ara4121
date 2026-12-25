# Command-line demo for ARA 4121 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4121"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4121.summary(lang)
puts Ara4121.privacy_note(lang)
puts
puts "== Ideas =="
Ara4121::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4121.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4121.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4121.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4121::Task.new("venue", true), Ara4121::Task.new("cake")]
guests = [Ara4121::Guest.new("Ana", 1, true), Ara4121::Guest.new("Bob", 1)]
moments = [Ara4121::Moment.new("19:00", "arrival"), Ara4121::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4121.tasks_done(tasks)}/#{tasks.size} (#{Ara4121.progress(Ara4121.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4121.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4121.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4121.budget_share(195.5, guests.size)}"
puts Ara4121.retrospective(moments, lang)
puts Ara4121.welcome("Allyson", lang)
