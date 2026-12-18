# Ativar sincronização privada do Atelier Financeiro

O site já tem a integração com Supabase. Para ativar a sincronização entre dispositivos, é necessário criar um projeto Supabase na sua própria conta.

## 1. Criar o banco
1. Acesse https://supabase.com/dashboard e crie um projeto.
2. Abra **SQL Editor** > **New query**.
3. Copie e execute todo o conteúdo do arquivo `supabase-schema.sql` deste repositório.
4. Em **Authentication** > **Providers** > **Email**, mantenha Email habilitado. Para simplificar o primeiro acesso, você pode desativar temporariamente a confirmação de e-mail; se mantiver a confirmação, confirme a mensagem recebida antes de entrar.

## 2. Copiar as credenciais públicas
1. No projeto, abra **Project Settings** > **API** (ou **Connect**).
2. Copie a **Project URL** e a chave **anon/public** ou **publishable**. Nunca use a `service_role` ou secret key no site.

## 3. Conectar o site
1. Abra https://simithalex10-png.github.io/Meu-controle-De-Gastos/ e vá a **Preferências e dados**.
2. Cole a URL e a chave pública nos campos de sincronização e toque em **Salvar configuração**.
3. Digite seu e-mail e crie uma conta com senha de pelo menos 8 caracteres.
4. Se a confirmação de e-mail estiver ativa, confirme a mensagem e depois entre.
5. Entre com a mesma conta em cada aparelho. Os dados passam a sincronizar entre eles.

## Segurança e comportamento
- A chave pública é própria para uso no navegador; a proteção real é feita pelas políticas RLS do SQL.
- Cada conta só pode ler e alterar a própria linha na tabela `finance_data`.
- Não publique nem compartilhe senhas ou chaves secretas. Não use a chave `service_role` no site.
- Antes da primeira conexão, faça um backup. Se ainda não existir uma linha na nuvem, o site envia os dados locais para a sua conta. Se já existir, a cópia da nuvem é carregada no aparelho.
- Sem conexão, o site continua guardando alterações localmente. Se o envio falhar, o indicador mostrará o problema; conecte-se e faça uma nova alteração para tentar sincronizar novamente.
