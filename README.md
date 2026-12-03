# EscalaFlow — Gestor de Escalas com sincronização online

## Novidades desta atualização

- **Tema claro/escuro**: botão "🌓 Tema" no cabeçalho alterna entre claro, escuro e automático (segue o sistema). A preferência fica salva no navegador.
- **Personalização de cores**: botão "🎨 Cores" abre um painel para escolher a cor de cada turno (ABR, INT, INT 2, INT 3, FEC, FOL), a cor de destaque dos botões e a cor do cabeçalho. As cores escolhidas valem também na impressão/PDF e ficam salvas automaticamente (no navegador e no banco SQLite sincronizado).
- **Banco SQLite relacional (CRUD)**: além da tabela `kv` já existente (usada internamente pelo app), o banco local agora também mantém tabelas relacionais `filiais`, `pessoas` e `escala_dias`, atualizadas automaticamente a cada alteração (inserção, atualização e exclusão) e incluídas no arquivo exportado em "Dados ▾ → Exportar banco SQLite (.sqlite)".
- **Dados extraídos da escala de Dezembro/2026**: veja `dados-extraidos-dezembro-2026.json` (no formato aceito por "Importar JSON nesta filial") e `banco-escalas.sql` (script pronto para popular um banco SQLite com os mesmos dados, incluindo a pessoa/linha "SUPORTE" que aparece na imagem original).

### Como importar os dados de Dezembro/2026 extraídos da imagem

1. Abra o site e clique em "Dados ▾" → "Importar JSON nesta filial".
2. Selecione o arquivo `dados-extraidos-dezembro-2026.json`.
3. Navegue até Dezembro de 2026 no seletor de mês para conferir a escala importada.


Aplicação web para escalas mensais por filial. Agora pode autenticar usuários e sincronizar o estado compartilhado entre navegadores/dispositivos por meio do Supabase (PostgreSQL + Realtime).

## Arquitetura

- **Hospedagem do site:** GitHub Pages (repositório pode ser público).
- **Banco de dados:** Supabase PostgreSQL, na nuvem.
- **Login:** Supabase Auth com e-mail e senha.
- **Sincronização:** Supabase Realtime + gravação automática do estado compartilhado.
- **Banco local:** SQLite no navegador continua como cache/backup local.
- **Acesso:** somente usuários criados pelo administrador no Supabase. O cadastro público deve permanecer desativado.

## Configuração obrigatória antes de publicar

### 1. Criar o projeto Supabase

1. Acesse https://supabase.com/ e crie um projeto no plano gratuito.
2. Guarde a senha do banco em um gerenciador de senhas. **Não use essa senha no site nem no GitHub.**
3. Em **Project Settings → API**, copie a **Project URL** e a chave **anon/public**.
4. Abra `config.js` e substitua os dois valores de exemplo:
   - `url`: Project URL;
   - `anonKey`: chave anon/public.
5. A chave `anon/public` pode aparecer no navegador; a proteção dos dados é feita pelas políticas RLS. **Nunca use a chave `service_role` no site.**

### 2. Criar a tabela e ativar segurança

1. No Supabase, abra **SQL Editor → New query**.
2. Cole o conteúdo de `supabase-schema.sql` e execute.
3. Confirme que a tabela `public.app_state` foi criada e que RLS está habilitado.

### 3. Criar exatamente dois usuários autorizados

1. No Supabase, abra **Authentication → Users → Add user**.
2. Crie o primeiro usuário com o e-mail e uma senha forte escolhidos por você.
3. Repita para o segundo usuário.
4. Em **Authentication → Settings / Sign In**, desative **Allow new users to sign up** (cadastro público).
5. Não coloque as duas senhas no código, em `.env`, no GitHub ou em mensagens. As senhas ficam guardadas pelo Supabase Auth e podem ser redefinidas pelo administrador.

O aplicativo não possui botão de cadastro. Sem uma conta previamente criada, a pessoa não consegue entrar.

### 4. Sobre o arquivo `.env`

O arquivo `.env.example` é apenas um modelo de referência para as configurações do projeto. O GitHub Pages publica arquivos estáticos e **não lê variáveis `.env`**. Por isso, para esta versão estática, a URL e a chave pública são colocadas em `config.js`. O `.gitignore` impede que um `.env` real seja enviado por engano.

Não é seguro criar um `.env` público contendo dois logins e duas senhas: qualquer visitante poderia copiá-los. O controle correto é criar as duas contas no Supabase Auth e manter o cadastro público desativado.

### 5. Publicar no GitHub Pages

1. Envie os arquivos do projeto para a raiz do repositório público.
2. Abra **Settings → Pages** e selecione a branch `main` e a pasta `/ (root)`.
3. Aguarde a publicação e acesse o endereço informado pelo GitHub.
4. Faça login com uma das duas contas criadas no Supabase.

## Como a sincronização funciona

Depois do login, o navegador carrega os dados compartilhados do Supabase. Alterações são enviadas automaticamente para a nuvem e eventos Realtime atualizam os outros navegadores conectados. A base SQLite local continua sendo usada como cache e permite exportar/importar backups.

**Atenção a edições simultâneas:** esta primeira implementação sincroniza o estado completo da aplicação. Se os dois usuários editarem exatamente ao mesmo tempo, a última gravação pode prevalecer. Evitem editar a mesma escala simultaneamente; exportem backups periódicos pelo menu de dados.

## Segurança e privacidade

- O repositório pode ser público porque não contém senhas de usuários nem chave administrativa.
- O site publicado é público, mas os dados da escala exigem autenticação.
- As políticas RLS limitam leitura e gravação a usuários autenticados.
- Como somente as duas contas criadas pelo administrador terão acesso (cadastro público desativado), apenas elas poderão consultar os dados.
- Não compartilhe a chave `service_role`, senha do banco ou senhas pessoais.
- Para retirar o acesso de alguém, remova/desative a conta correspondente em Supabase → Authentication → Users.

## Limitações do plano gratuito

O Supabase Free tem limites de armazenamento, tráfego e atividade; projetos gratuitos podem ser pausados por inatividade conforme as regras vigentes do serviço. Verifique os limites atuais no painel do Supabase antes de depender do sistema em produção.

## Executar localmente

Sirva a pasta com um servidor HTTP (não abra `index.html` diretamente por `file://`):
```bash
python -m http.server 8000
```
Acesse `http://localhost:8000`, após configurar `config.js` e o Supabase.
