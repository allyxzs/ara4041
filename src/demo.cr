# Command-line demo for ARA 4041 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4041"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4041.summary(lang)
puts Ara4041.privacy_note(lang)
puts
puts "== Ideas =="
Ara4041::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4041.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4041.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4041.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4041::Task.new("venue", true), Ara4041::Task.new("cake")]
guests = [Ara4041::Guest.new("Ana", 1, true), Ara4041::Guest.new("Bob", 1)]
moments = [Ara4041::Moment.new("19:00", "arrival"), Ara4041::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4041.tasks_done(tasks)}/#{tasks.size} (#{Ara4041.progress(Ara4041.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4041.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4041.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4041.budget_share(195.5, guests.size)}"
puts Ara4041.retrospective(moments, lang)
puts Ara4041.welcome("Allyson", lang)
