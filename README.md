# Meta do mês

App gamificado: a conta do mês é um chefão com barra de vida; cada venda registrada tira vida dele.
Login por link mágico no email (Supabase), liberado só para o email configurado.

## Configurar (uma vez)
1. Crie um projeto grátis em https://supabase.com.
2. SQL Editor > cole `supabase.sql` > Run.
3. Authentication > URL Configuration: em **Site URL** e **Redirect URLs** coloque o endereço do GitHub Pages (ex.: `https://imthemindset.github.io/meta-do-mes/`).
4. Project Settings > API: copie a Project URL e a chave `anon` para `config.js`.
5. No GitHub: Settings > Pages > Deploy from branch `main` / root.
