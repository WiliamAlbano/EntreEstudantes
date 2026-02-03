# Database Documentation

## Visão Geral
A base de dados do **EntreEstudantes** foi concebida para ser simples,
segura e escalável, suportando uma plataforma de conexão entre estudantes
universitários com forte foco em privacidade, consentimento mútuo e
integridade dos dados.

O sistema utiliza uma abordagem **relacional**, permitindo uma estrutura
organizada, clara e de fácil manutenção ao longo do tempo.

---

## Objetivos da Base de Dados
- Armazenar apenas informações essenciais dos utilizadores
- Separar dados sensíveis de dados públicos
- Permitir a geração de compatibilidade baseada em interesses
- Facilitar futuras expansões do sistema
- Garantir segurança e privacidade dos dados

---

## Princípios de Design
- **Separação de responsabilidades** (autenticação ≠ perfil)
- **Minimização de dados**
- **Privacidade por padrão**
- **Consentimento como regra**
- **Extensibilidade futura**
- **Consistência relacional**

---

## Entidades Principais

### User (Utilizador)
Responsável pela identidade do utilizador dentro do sistema e pelos dados
necessários à autenticação.

**Responsabilidades:**
- Autenticação do utilizador
- Gestão da conta
- Controlo de acesso à plataforma

---

### Profile (Perfil)
Contém informações pessoais visíveis para outros utilizadores **apenas em
caso de compatibilidade**.

**Responsabilidades:**
- Apresentação do utilizador
- Dados pessoais básicos
- Preferências públicas

---

### Interest (Interesse)
Representa os interesses disponíveis na plataforma, organizados por
categorias definidas pelo sistema.

**Categorias iniciais:**
- Música
- Hobbies
- Filmes
- Séries
- comida
- date ideal

---

### UserInterest (Interesse do Utilizador)
Entidade responsável pela ligação entre utilizadores e interesses,
permitindo uma relação de muitos-para-muitos.

**Responsabilidades:**
- Associar utilizadores aos seus interesses
- Servir de base para o cálculo de compatibilidade

---

### Match
Regista interações de afinidade entre utilizadores, através de um sistema
de likes silenciosos.

**Responsabilidades:**
- Armazenar likes individuais
- Determinar compatibilidade mútua
- Controlar a visualização de perfis compatíveis

---

## Relacionamentos
- Um utilizador possui **um único perfil**
- Um utilizador pode ter **vários interesses**
- Um interesse pode estar associado a **vários utilizadores**
- Um match envolve **dois utilizadores**

---

## Segurança e Privacidade
- Senhas nunca são armazenadas em texto simples
- Dados sensíveis não são expostos publicamente
- Perfis só são visíveis mediante critérios de compatibilidade
- O acesso aos dados segue o princípio de **mínimo privilégio**

---

## Ciclo de Vida dos Dados
- As contas são criadas com registo de data
- Os perfis tornam-se visíveis apenas após validação de compatibilidade
- Os utilizadores podem eliminar as suas contas a qualquer momento
- Dados podem ser mantidos temporariamente para fins de integridade e auditoria

---

## Escalabilidade e Evolução
A estrutura da base de dados permite:
- Adição de novas categorias de interesses
- Expansão para novos tipos de interações
- Implementação futura de sistemas de denúncia
- Manutenção do projeto por longos períodos

---

## Considerações Finais
Esta base de dados foi desenhada para atender tanto a um projeto de curta
duração quanto a uma plataforma com potencial de crescimento, mantendo
sempre o foco na segurança, simplicidade e experiência do utilizador.

