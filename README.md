# Atelier Financeiro

Painel pessoal de gestão financeira com identidade visual sofisticada, desenvolvido em HTML, CSS e JavaScript.

## Funcionalidades iniciais

- Painel com receitas, despesas, saldo e contas pendentes.
- Cadastro detalhado de receitas e despesas, incluindo categoria, subcategoria, estabelecimento, valores previsto e realizado, datas, pagamento, cartão/conta, parcelas, recorrência, responsável e observações.
- Histórico com filtros, edição e exclusão.
- Orçamentos por categoria e metas financeiras.
- Cadastro de contas e cartões.
- Gráficos de fluxo financeiro e distribuição de despesas.
- Exportação CSV e backup/restauração JSON.

## Publicação pelo GitHub Pages

1. Abra **Settings** neste repositório.
2. Entre em **Pages**.
3. Em **Build and deployment**, selecione **Deploy from a branch**.
4. Escolha a branch **main** e a pasta **/(root)**.
5. Clique em **Save**. O GitHub mostrará o endereço público quando a publicação terminar.

## Privacidade e armazenamento

Nesta versão, os registros ficam no armazenamento local do navegador (`localStorage`). Eles não são enviados ao GitHub. Cada navegador/perfil mantém seus próprios dados. Para usar em outro aparelho, exporte um backup JSON e restaure-o no outro dispositivo. Sincronização automática entre aparelhos e múltiplos usuários exige um serviço de banco de dados e autenticação, que ainda não estão configurados.

## Arquivos

- `index.html`: aplicação web completa.
- `README.md`: documentação e instruções de publicação.
