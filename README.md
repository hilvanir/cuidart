# Cuidart — o portal de cuidados do Arthur

Aplicativo compartilhado de verdade, instalável (PWA), com login por e-mail
(Supabase Auth) e dados no Supabase — todos veem tudo, perfis servem para
registrar o que é de cada responsabilidade.

## O que já existe
- Supabase: projeto `cuidart`, https://zoppjzsangsgmmjzyipd.supabase.co, São Paulo, Free
- Tabelas (public, RLS só para autenticados): profiles, appointments, medications,
  documents, messages, routine_items — já criadas, vazias
- Vercel: conta hilvanir-3162, time "Cuidart", Hobby, sem projeto ainda
- Código: esta pasta (`~/workspace/cuidart/`)

## O que falta (passo a passo, para o agente com navegador)
1. **GitHub:** criar um repositório `cuidart` (conta do Hilvanir) e enviar esta pasta.
   Não existe repositório ainda — é o único bloqueio que travou a Vercel.
2. **Supabase Auth:** em Authentication > Settings, confirmar que "Confirm email"
   está como a família quer (recomendado: desligado no início, para a equipe
   entrar sem fricção; ligar depois se quiser). Criar o primeiro usuário
   (hilvanir@gmail.com) em Authentication > Users, ou usar "Criar conta" no app.
3. **Seed:** rodar `seed.sql` no SQL Editor do Supabase, OU entrar no app e
   tocar em Equipe > "Semear dados do Cuidart" (só se as tabelas estiverem vazias).
4. **Vercel:** New Project > Import Git Repository > repositório `cuidart`.
   Environment Variables:
   - `NEXT_PUBLIC_SUPABASE_URL` = https://zoppjzsangsgmmjzyipd.supabase.co
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` = a anon key do projeto (Settings > API)
   Deploy. O endereço será algo como `cuidart.vercel.app`.
   Nunca coloque a service_role key no Vercel nem no código.
5. **Verificar:** abrir o link, criar/entrar com login, conferir Início, Agenda,
   Remédios, Documentos, Mural, Rotina e Equipe, postar uma mensagem de teste
   no mural e ver se ela aparece para outro login. Depois, compartilhar o link
   no WhatsApp; cada pessoa instala na tela inicial (Android: Instalar;
   iPhone: Compartilhar → Adicionar à Tela de Início).

## Arquivos
- `index.html` — app completo (login, 7 telas, ações rápidas por perfil, seed embutido)
- `manifest.webmanifest`, `sw.js`, `icon.svg` — PWA instalável
- `build.js`, `package.json`, `vercel.json` — gera `config.js` a partir das env vars no deploy
- `seed.sql` — dados reais do Cuidart
- `.env.example` — variáveis necessárias, sem valores secretos

## Dados reais embutidos (não inventar nada além disto)
Arthur, 8 anos, autismo (TEA) diagnóstico principal; exoma ARID2 / Coffin-Siris 6
(OMIM 609539), SFARI 2S. Musicoterapia Mel quintas 17:30; Bruna Patrão
quintas 18:00–18:50 na Climet; Fono Simone sextas 14:30; Psicóloga ABA
quintas 16:00 a partir de jan/2027. Ritalina depois do almoço, antes da aula
das 13:00; Risperidona gotas de manhã + comprimido no início da noite;
Canabidiol gotas de manhã. Doses não informadas — não inventar.
