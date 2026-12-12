# Meta do mês

App gamificado: a conta do mês é um chefão com barra de vida; cada venda registrada tira vida dele.
Login por email e senha (Supabase), liberado só para o email configurado.

## Configurar (uma vez)
1. Crie um projeto grátis em https://supabase.com.
2. SQL Editor > cole `supabase.sql` > Run.
3. Authentication > Users > Add user > Create new user: seu email + senha, marcando "Auto Confirm User".
4. Project Settings > API: copie a Project URL e a chave `anon` para `config.js`.
5. No GitHub: Settings > Pages > Deploy from branch `main` / root.

## Pomar do Nicolas (`/nicolas/`)

Jogo de contas e investimentos para o Nicolas: https://imthemindset.github.io/meta-do-mes/nicolas/

- Funciona sem login, salvando no próprio celular.
- Para sincronizar entre celulares, toque em "De verdade" > "Entrar para sincronizar" com o mesmo email e senha deste app. O progresso fica numa linha da tabela `itens` (id `jogo_nicolas`), que o Meta do mês ignora.

### Várias famílias no Pomar
Rode `nicolas/jogo.sql` uma vez no SQL Editor do Supabase. Cada conta criada pelo jogo ganha a própria linha na tabela `jogo` (RLS por `user_id`). O Meta do mês não muda.
