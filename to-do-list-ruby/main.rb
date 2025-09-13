require 'json'
require './task'
require './todo_list'

# Interface de linha de comando
todo = TodoList.new

loop do
  puts "\n=== MENU ==="
  puts '1. Adicionar tarefa'
  puts '2. Listar tarefas'
  puts '3. Marcar tarefa como concluída'
  puts '4. Remover tarefa'  # Nova opção para remover tarefa
  puts '5. Sair'
  print 'Escolha uma opção: '
  choice = gets.chomp.to_i

  case choice
  when 1
    print 'Digite o título da tarefa: '
    title = gets.chomp
    todo.add_task(title)
  when 2
    todo.list_tasks
  when 3
    todo.list_tasks
    print 'Número da tarefa a marcar como concluída: '
    index = gets.chomp.to_i
    if index.between?(1, todo.instance_variable_get(:@tasks).size)
      todo.mark_complete(index)
    else
      puts 'Índice inválido.'
    end
  when 4
    todo.list_tasks
    print 'Número da tarefa a remover: '
    index = gets.chomp.to_i
    if index.between?(1, todo.instance_variable_get(:@tasks).size)
      todo.remove_task(index)
    else
      puts 'Índice inválido.'
    end
  when 5
    puts 'Até logo...'
    break
  else
    puts 'Opção inválida.'
  end
end