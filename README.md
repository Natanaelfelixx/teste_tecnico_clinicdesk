# Task Manager API

Desafio Técnico – Ruby on Rails (API) para gerenciamento de tarefas.

## 🛠 Tecnologias

- Ruby 3.x
- Rails 8.1.2
- SQLite3
- RSpec (Testes)
- Kaminari (Paginação)

## 🚀 Como rodar o projeto

### Pré-requisitos
Certifique-se de ter Ruby e Rails instalados.

### Setup

1. **Instale as dependências:**
   ```bash
   bundle install
   ```

2. **Configure o banco de dados:**
   ```bash
   rails db:migrate
   ```

3. **Inicie o servidor:**
   ```bash
   rails server
   ```
   A API estará disponível em `http://localhost:3000`.

## 📖 Documentação da API

### Endpoints

#### 1. Listar Tarefas
**GET** `/tasks`

Parâmetros opcionais (Filtros e Paginação):
- `title` (busca por parte do título)
- `status` (pending, doing, done)
- `due_date` (YYYY-MM-DD)
- `page` (número da página, ex: 1)
- `per_page` (itens por página, ex: 10)
- `sort_by` (campo para ordenação, ex: due_date)
- `direction` (asc ou desc)

Exemplo de busca por título:
```bash
curl "http://localhost:3000/tasks?title=Reunião"
```

### Funcionalidades Extras
- **Busca Textual**: Filtre tarefas pelo título.
- **Internacionalização (I18n)**: Respostas de erro em Português (pt-BR).
- **Seeds**: Popule o banco com dados de teste rodando `rails db:seed`.

#### 2. Detalhar Tarefa
**GET** `/tasks/:id`

Exemplo:
```bash
curl http://localhost:3000/tasks/1
```

#### 3. Criar Tarefa
**POST** `/tasks`

Body (JSON):
```json
{
  "title": "Minha Tarefa",
  "description": "Detalhes da tarefa",
  "status": "pending",
  "due_date": "2026-02-20"
}
```

Exemplo:
```bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"title":"Nova Tarefa", "status":"pending"}' \
     http://localhost:3000/tasks
```

#### 4. Atualizar Tarefa
**PATCH** `/tasks/:id`

Body (JSON):
```json
{
  "status": "done"
}
```

Exemplo:
```bash
curl -X PATCH -H "Content-Type: application/json" \
     -d '{"status":"done"}' \
     http://localhost:3000/tasks/1
```

#### 5. Deletar Tarefa
**DELETE** `/tasks/:id`

Exemplo:
```bash
curl -X DELETE http://localhost:3000/tasks/1
```

## ✅ Como rodar os testes

O projeto utiliza RSpec para testes automatizados.

```bash
bundle exec rspec
```

Isso executará testes de modelo e de requisição (request specs).
