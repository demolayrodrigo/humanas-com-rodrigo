# Guia Rápido: Ativar o Ranking Online ("Melhores do Mês") com Supabase

Por padrão, a **Arena de Jogos** já funciona 100% offline/estática no navegador (salvando o histórico local no dispositivo). Para ativar o **Ranking Oficial Online compartilhado entre todos os alunos**, siga estes 4 passos gratuitos:

1. **Crie um projeto gratuito no Supabase:** acesse `https://supabase.com`, crie sua conta e clique em **New Project** (ex.: `humanas-com-rodrigo`).
2. **Crie a tabela e a trava da 1ª tentativa:** no menu esquerdo do Supabase, abra **SQL Editor**, cole todo o conteúdo do arquivo `supabase_setup.sql` (nesta mesma pasta) e clique em **Run**.
   - Esse script cria um índice único (`idx_unique_official_attempt`) garantindo no próprio servidor que **apenas a 1ª tentativa oficial de cada e-mail por mês entre no Ranking**, enquanto novas tentativas ficam registradas apenas como treino.
3. **Copie suas chaves públicas:** vá em **Project Settings → API** e copie:
   - `Project URL`
   - `anon public key`
4. **Cole em `jogos/supabase-config.js`:** abra o arquivo `jogos/supabase-config.js`, preencha `url` e `anonKey`, suba para o GitHub e o Netlify publicará automaticamente com o Ranking Online ativo!

## Como trocar o desafio todo mês
No arquivo `jogos/index.html`, basta alterar `roundId` (ex.: `"2026-12"` → `"2027-01"`) e, se desejar, substituir as 15 questões do objeto `desafioMensal`. O histórico dos meses anteriores permanece salvo no banco para consulta do professor.
