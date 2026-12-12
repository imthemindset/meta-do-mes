# Meta do mês

App gamificado: a conta do mês é um chefão com barra de vida; cada venda registrada tira vida dele.
Login por email e senha (Supabase), liberado só para o email configurado.

## Configurar (uma vez)
1. Crie um projeto grátis em https://supabase.com.
2. SQL Editor > cole `supabase.sql` > Run.
3. Authentication > Users > Add user > Create new user: seu email + senha, marcando "Auto Confirm User".
4. Project Settings > API: copie a Project URL e a chave `anon` para `config.js`.
5. No GitHub: Settings > Pages > Deploy from branch `main` / root.
