Task.destroy_all

# Pending Tasks
5.times do |i|
  Task.create!(
    title: "Tarefa Pendente #{i + 1}",
    description: "Descrição da tarefa pendente #{i + 1}",
    status: :pending,
    due_date: Date.today + (i + 1).days
  )
end

# Doing Tasks
3.times do |i|
  Task.create!(
    title: "Tarefa em Andamento #{i + 1}",
    description: "Descrição da tarefa em andamento #{i + 1}",
    status: :doing,
    due_date: Date.today + 10.days
  )
end

# Done Tasks
2.times do |i|
  Task.create!(
    title: "Tarefa Concluída #{i + 1}",
    description: "Descrição da tarefa concluída #{i + 1}",
    status: :done,
    due_date: Date.today - (i + 1).days
  )
end
