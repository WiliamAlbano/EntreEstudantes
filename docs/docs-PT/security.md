## Segurança

A segurança do **EntreEstudantes** é tratada como prioridade desde a concepção
da plataforma.

---

## Autenticação
- Autenticação baseada em token
- Tokens são obrigatórios para rotas protegidas
- Senhas armazenadas apenas em formato hash

---

## Proteção de Dados
- Dados sensíveis não são expostos publicamente
- Perfis só são visíveis mediante compatibilidade

---

## Controlo de Acesso
- Cada utilizador só pode aceder aos seus próprios dados
- Tentativas de acesso não autorizado são bloqueadas
- Validação de permissões em todas as rotas

---

## Prevenção de Abuso
- Rate limiting em endpoints sensíveis
- Validação de entrada em todas as requisições
- Proteção contra spam e múltiplas contas

