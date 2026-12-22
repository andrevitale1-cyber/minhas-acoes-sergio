<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.
<!-- LOVABLE:END -->

# Minhas Ações

- **`main` é a produção.** Um push nela publica o site do cliente na Vercel e aparece no Lovable, por isso toda mudança entra por pull request.
- **Antes de abrir o PR, rode `bash scripts/check.sh`.** Funciona num clone novo, sem `.env.local`, e é o mesmo comando do CI.
- **O lock é o `bun.lock`.** Instale com `bun install`; um `package-lock.json` ao lado faz a Vercel e o Lovable instalarem versões diferentes.
- **`scripts/migrate-db.mjs` escreve no banco de produção,** porque o `DATABASE_URL` do `.env.local` é o do cliente. Rode só quando pedirem.
- **O papel do Sérgio vem de `SERGIO_CLERK_USER_ID`, conferido no servidor.** Se vier do navegador, qualquer pessoa consegue moderar.
- **Faltou histórico de cotação: mostre como indisponível.** Preço inventado engana quem investe.

Banco, login e publicação estão em `SETUP.md`; cotações, em `MERCADO.md`; rotas, em `src/routes/README.md`.
