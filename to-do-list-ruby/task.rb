class Task
    attr_accessor :title, :completed # cria automaticamente os métodos getter e setter para esses atributos.
  
    def initialize(title, completed = false) # Define o construtor da classe. Inicia a tarefa com um título e o status (por padrão, false = não concluída).
      @title = title
      @completed = completed
    end
  
    def to_h
      { title: @title, completed: @completed } # Retorna um hash com os atributos da tarefa.
    end
  
    def self.from_h(hash) # Método de classe que cria uma nova instância de Task a partir de um hash.
      Task.new(hash['title'], hash['completed'])
    end
  end