# Command-line demo for ARA 4349 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4349"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4349.summary(lang)
puts Ara4349.privacy_note(lang)
puts
puts "== Ideas =="
Ara4349::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4349.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4349.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4349.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4349::Task.new("venue", true), Ara4349::Task.new("cake")]
guests = [Ara4349::Guest.new("Ana", 1, true), Ara4349::Guest.new("Bob", 1)]
moments = [Ara4349::Moment.new("19:00", "arrival"), Ara4349::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4349.tasks_done(tasks)}/#{tasks.size} (#{Ara4349.progress(Ara4349.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4349.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4349.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4349.budget_share(195.5, guests.size)}"
puts Ara4349.retrospective(moments, lang)
puts Ara4349.welcome("Allyson", lang)
