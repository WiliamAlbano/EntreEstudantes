# API Documentation

## Visão Geral
A API do **EntreEstudantes** é responsável por gerir autenticação,
perfis de utilizadores, interesses, compatibilidade e matches,
respeitando princípios de privacidade, consentimento e segurança.

A API segue um estilo **RESTful**, com respostas em **JSON**.

---

## Princípios da API
- Stateless (sem sessão no servidor)
- Autenticação baseada em token
- Separação clara de responsabilidades
- Acesso controlado por permissões
- Dados sensíveis protegidos por padrão

---

## Autenticação

### Registro
**POST** `/auth/register`

Cria uma nova conta de utilizador.

**Campos esperados:**
- email
- password

**Regras:**
- Email único
- Password armazenada com hash
- Idade mínima validada no perfil (≥ 18)

---

### Login
**POST** `/auth/login`

Autentica o utilizador e retorna um token.

**Campos esperados:**
- email
- password

**Resposta:**
- access_token
- token_expiration

---

### Logout
**POST** `/auth/logout`

Invalida o token atual.

---

## Utilizador

### Obter dados do utilizador autenticado
**GET** `/users/me`

Retorna informações básicas da conta autenticada.

---

### Eliminar conta
**DELETE** `/users/me`

Remove a conta do utilizador (soft delete).

---

## Perfil

### Criar ou atualizar perfil
**POST** `/profile`

Cria ou atualiza o perfil do utilizador autenticado.

**Campos possíveis:**
- name
- age
- university
- course
- classroom
- year
- instagram (opcional)
- bio

---

### Ver perfil compatível
**GET** `/profiles/{id}`

Retorna o perfil de outro utilizador **apenas se houver compatibilidade**.

---

## Interesses

### Listar interesses disponíveis
**GET** `/interests`

---

### Definir interesses do utilizador
**POST** `/interests`

Associa interesses ao utilizador autenticado.

---

### Listar perfis compatíveis
**GET** `/matches/compatible`

Retorna perfis com base em interesses e critérios definidos.

---

### Like silencioso
**POST** `/matches/like`

Regista um like.

**Campos esperados:**
- target_user_id

---

## 🔍 Filtros

### Filtrar perfis
**GET** `/filters`

Filtros possíveis:
- universidade
- interesses
- religião (opcional)

---

## Erros e Respostas

### Códigos comuns
- 200 OK
- 201 Created
- 400 Bad Request
- 401 Unauthorized
- 403 Forbidden
- 404 Not Found
- 500 Internal Server Error

---

## Segurança
- Tokens obrigatórios para rotas protegidas
- Validação de entrada em todas as requisições
- Rate limit para prevenir abuso
- Dados sensíveis ocultos por padrão

---

### Eliminar conta
**DELETE** `/users/me`

Remove a conta do utilizador de forma segura (soft delete).

**Observações:**
- A conta deixa de estar acessível imediatamente
- Os dados podem ser mantidos temporariamente para integridade do sistema

---
## Considerações Finais
Esta API foi desenhada para ser simples, segura e extensível,
servindo tanto um projeto experimental quanto uma plataforma
com potencial de crescimento.

