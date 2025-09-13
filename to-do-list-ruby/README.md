# Gerenciador de Tarefas
Atividade Prática para a matéria de Análise de Linguagens de Programação. Estudamos a história e a biblioteca de linguagem ruby e colocamos em prática alguns conceitos básicos da linguagens para um app de to do list.

Este é um programa simples de **gerenciamento de tarefas** desenvolvido em **Ruby**. O programa permite adicionar, listar, marcar como concluída, remover tarefas e salvar as alterações em um arquivo JSON para persistência.

## Estrutura do Programa

O programa é dividido em três arquivos principais:

### 1. `task.rb`
Define a classe `Task`, que representa uma única tarefa. Cada tarefa possui um título e um status (se está concluída ou não).

#### Métodos:
- `initialize`: Inicializa a tarefa com um título e define o status como não concluído.
- `mark_complete`: Marca a tarefa como concluída.

### 2. `todo_list.rb`
Define a classe `TodoList`, que gerencia a lista de tarefas. Esta classe possui métodos para adicionar, listar, remover e marcar tarefas como concluídas.

#### Métodos:
- `add_task`: Adiciona uma nova tarefa à lista.
- `list_tasks`: Exibe todas as tarefas na lista, indicando se estão concluídas ou não.
- `mark_complete`: Marca uma tarefa como concluída com base no índice fornecido.
- `remove_task`: Remove uma tarefa com base no índice.
- `save_tasks`: Salva a lista de tarefas em um arquivo JSON para persistência entre execuções do programa.

### 3. `main.rb`
Implementa a interface de linha de comando, onde o usuário pode interagir com o programa. O usuário pode:
- Adicionar uma nova tarefa.
- Listar todas as tarefas.
- Marcar uma tarefa como concluída.
- Remover uma tarefa.

O programa exibe um menu com as opções e aguarda a entrada do usuário, executando a ação correspondente.

## Como Funciona

### Inicialização do Programa
Ao iniciar o programa, ele cria uma instância de `TodoList` chamada `todo`. As tarefas são carregadas do arquivo JSON para que, em execuções subsequentes, as tarefas não sejam perdidas.

### Interação com o Usuário
O programa exibe um menu de opções e aguarda a escolha do usuário. Dependendo da opção escolhida, o programa executa a ação correspondente:
- **Adicionar Tarefa**: O usuário fornece um título e a tarefa é adicionada à lista.
- **Listar Tarefas**: O programa exibe todas as tarefas e seus status.
- **Marcar como Concluída**: O usuário escolhe o índice da tarefa para marcar como concluída.
- **Remover Tarefa**: O usuário escolhe o índice da tarefa para removê-la da lista.
- **Sair**: O programa encerra a execução.

### Persistência de Dados
A lista de tarefas é salva no arquivo `tasks.json` sempre que há uma alteração nas tarefas (adicionar, remover ou marcar como concluída). Isso garante que as alterações sejam mantidas entre diferentes execuções do programa.

## Funcionamento Interno

### Classe `Task`
Cada instância da classe `Task` representa uma tarefa individual. Ela armazena o título da tarefa e se ela foi concluída.

### Classe `TodoList`
A classe `TodoList` gerencia um conjunto de tarefas, permitindo adicionar, listar, marcar como concluída e remover tarefas. A lista de tarefas é armazenada em uma variável de instância `@tasks`. O método `save_tasks` é usado para persistir a lista de tarefas em um arquivo JSON.

## Funcionalidades Principais

- **Adicionar Tarefa**: O programa solicita um título para a tarefa e a adiciona à lista.
- **Listar Tarefas**: Exibe todas as tarefas, com a indicação de status (concluída ou não).
- **Marcar Como Concluída**: Permite que o usuário marque uma tarefa como concluída, alterando seu status.
- **Remover Tarefa**: Permite que o usuário remova uma tarefa da lista com base no índice.

## Conclusão
Este programa oferece uma maneira simples e eficiente de gerenciar tarefas em um formato de lista. Ele utiliza conceitos de **Orientação a Objetos**, como encapsulamento e abstração, para manter o código organizado e modular. A persistência dos dados com um arquivo JSON garante que as tarefas não sejam perdidas entre as execuções do programa.

---

**Desenvolvido por Brayan Adeolá, 
