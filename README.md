# Impactar · Controle de Vagas

Sistema para abrir vagas e acompanhar se cada uma está **aberta**, **fechada** ou **finalizada**, com histórico de mudanças. Os dados ficam num banco Supabase compartilhado e o acesso exige login.

## Como colocar no ar
1. Crie (ou escolha um dedicado) projeto no Supabase.
2. No **SQL Editor**, rode `supabase/schema.sql`.
3. Em **Authentication > Users**, crie os usuários da equipe (e-mail e senha). Em **Authentication > Sign In / Providers**, desative "Allow new users to sign up" para só quem você criou entrar.
4. Em **Project Settings > API**, copie a URL e a chave *publishable* e cole em `SUPABASE_URL` e `SUPABASE_KEY` no topo do script de `index.html`.
5. Abra `index.html` no navegador ou hospede como site estático.
