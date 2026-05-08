# Gerenciador de Carteiras

Aplicação Rails para gerenciar usuários e suas carteiras virtuais, com interface web e API JSON.

Cada usuário possui uma carteira que registra créditos e débitos, calcula saldo automaticamente e mantém o histórico de transações.

---

## Tecnologias

- Ruby 3.2.2
- Rails 8
- PostgreSQL
- Docker / Docker Compose
- Importmap + Stimulus
- I18n em português (pt-BR)

---

## Recursos implementados

- Listar usuários
- Criar novo usuário
- Editar usuário existente
- Exibir detalhes do usuário e saldo da carteira
- Registrar crédito e débito na carteira
- Histórico de transações ordenado por data/hora
- Validação de saldo para impedir débitos maiores que o disponível
- Formatação de valores em real (R$)
- Máscara de moeda no input com vírgula automática
- API JSON com endpoints de saldo, entradas e criação de transações
- Filtro de entradas por período

---

## Requisitos

- Docker
- Docker Compose
- Ruby 3.2.2
- PostgreSQL (opcional se usar Docker)

---

## Como executar

### Com Docker

1. Clone o repositório:

```bash
git clone <https://github.com/ligiakaylanne/Desafio.git>
cd challenge-2
```

2. Construa os containers:

```bash
docker compose build
```

3. Crie e migre o banco de dados:

```bash
docker compose run --rm web rails db:create db:migrate
```

4. Inicie a aplicação:

```bash
docker compose up
```

5. Acesse:

```text
http://localhost:3000
```

### Sem Docker (opcional)

1. Instale dependências:

```bash
bundle install
```

2. Crie e migre o banco de dados:

```bash
rails db:create db:migrate
```

3. Inicie o servidor:

```bash
rails server
```

---

## API JSON

### Obter saldo da carteira

```http
GET /api/users/:id/wallet/balance
```

Resposta de exemplo:

```json
{
  "balance": 100.0
}
```

---

### Obter entradas da carteira

```http
GET /api/users/:id/wallet/entries
```

Parâmetros opcionais:

- `start_date=YYYY-MM-DD`
- `end_date=YYYY-MM-DD`

Exemplo de resposta:

```json
[
  {
    "id": 1,
    "amount": 100.0,
    "entry_type": "credit",
    "description": "Depósito",
    "created_at": "2026-05-07T12:00:00.000Z"
  }
]
```

---

### Criar entrada na carteira

```http
POST /api/users/:id/wallet/entries
```

Corpo da requisição:

```json
{
  "amount": 100.0,
  "entry_type": "credit",
  "description": "Depósito"
}
```

Resposta de exemplo:

```json
{
  "id": 1,
  "amount": 100.0,
  "entry_type": "credit",
  "description": "Depósito",
  "created_at": "2026-05-07T12:00:00.000Z"
}
```

---

## Rotas principais

- `GET /` — lista de usuários
- `GET /users/new` — novo usuário
- `GET /users/:id` — detalhes do usuário
- `GET /users/:id/edit` — editar usuário
- `GET /users/:user_id/wallet_entries/new` — nova transação

---

## Testes

A suíte de testes está disponível em `test/`.

Para executar os testes:

```bash
docker compose exec web rails test
```

---

## Regras de negócio

- Cada usuário recebe uma carteira automaticamente
- O saldo é calculado como créditos menos débitos
- Débitos maiores que o saldo não são permitidos
- Valores exibidos no front-end usam formatação de real brasileiro

---

## Observações

- O projeto foi desenvolvido para ser simples de configurar e executar em ambientes Unix.
- Autenticação não está implementada, pois não é exigido no desafio.

---

## Autor

Lígia Kaylanne
