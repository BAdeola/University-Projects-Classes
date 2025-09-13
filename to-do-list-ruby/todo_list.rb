require 'json'
require_relative 'task'

class TodoList # Classe que gerencia a lista de tarefas.
  def initialize(file_path = 'tasks.json') # Define o construtor da classe. Inicia a lista de tarefas a partir de um arquivo JSON.
    @file_path = file_path
    @tasks = load_tasks
  end

  def add_task(title) # Adiciona uma nova tarefa à lista.
    @tasks << Task.new(title)
    save_tasks
    puts "✅ Tarefa '#{title}' adicionada."
  end

  def list_tasks # Lista todas as tarefas na lista.
    puts "\n📋 Tarefas:"
    @tasks.each_with_index do |task, index|
      status = task.completed ? '✅' : '❌'
      puts "#{index + 1}. [#{status}] #{task.title}"
    end
  end

  def mark_complete(index) # Marca uma tarefa como concluída com base no índice.
    task = @tasks[index - 1]
    task.completed = true
    save_tasks
    puts "✔️ Tarefa '#{task.title}' marcada como concluída."
  end

  def remove_task(index)
    task = @tasks.delete_at(index - 1)  # Remove o item pelo índice
    if task
      save_tasks
      puts "Tarefa '#{task.title}' removida com sucesso!"
    else
      puts 'Tarefa não encontrada!'
    end
  end
  private
  def save_tasks # Salva a lista de tarefas em um arquivo JSON.
    data = @tasks.map(&:to_h)
    File.write(@file_path, JSON.pretty_generate(data))
  end

  def load_tasks # Carrega a lista de tarefas a partir de um arquivo JSON.
    return [] unless File.exist?(@file_path)

    data = JSON.parse(File.read(@file_path))
    data.map { |task_hash| Task.from_h(task_hash) }
  end
end