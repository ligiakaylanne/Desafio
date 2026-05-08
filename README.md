# Gerenciador de Carteiras

Aplicação desenvolvida para o desafio técnico.

O sistema permite gerenciar usuários e suas carteiras virtuais, incluindo créditos, débitos e histórico de transações.

---

## Tecnologias

- Ruby on Rails
- PostgreSQL
- Ruby 3.2.2
- Rails 8
- JSON API

---

## Funcionalidades

- Listar usuários
- Criar usuários
- Visualizar detalhes do usuário
- Criação automática de carteira
- Creditar carteira
- Debitar carteira
- Impedir saldo negativo
- Visualizar saldo da carteira
- Listar transações da carteira
- Filtrar transações por período
- API JSON

---

## Instalação e Configuração

### Clonar repositório

```bash
git clone https://github.com/ligiakaylanne/Desafio.git
cd Desafio
```

### Instalar dependências

```bash
bundle install
```

### Criar banco de dados

```bash
docker-compose run --rm web rails db:create db:migrate
```

### Iniciar servidor

```bash
docker-compose up
```

A aplicação estará rodando em:

```
http://localhost:3000
```

**Nota:** Este projeto utiliza Docker para o ambiente de desenvolvimento. Certifique-se de ter o Docker e Docker Compose instalados.

---

## Endpoints da API

### Obter saldo da carteira

```http
GET /api/users/:id/wallet/balance
```

Exemplo de resposta:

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

Filtrar por período:

```http
GET /api/users/:id/wallet/entries?start_date=2026-05-01&end_date=2026-05-31
```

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

Exemplo de resposta:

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

## Regras de Negócio

- Todo usuário recebe automaticamente uma carteira
- O saldo da carteira é calculado dinamicamente
- Débitos maiores que o saldo não são permitidos

---

## Autor

Lígia Kaylanne