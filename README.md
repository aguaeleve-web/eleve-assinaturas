# éleve · Estúdio de Assinaturas

Gera a **assinatura de e-mail** e a **foto de perfil do WhatsApp** usando as artes oficiais **sem alterações** (apenas **Nome** e **Cargo** são desenhados nas imagens).

Inclui também:
1. **Assinatura com links clicáveis (HTML):** monta a tabela HTML com a imagem da assinatura e links clicáveis logo abaixo (`mailto:` para e-mail, `tel:` para ligação, `https://wa.me/` para WhatsApp e link para o site), com suporte a imagem embutida (Outlook / Apple Mail) ou link público (Gmail).
2. **Geração da equipe inteira em `.zip` (aba Equipe / lote):** basta colar a lista de colaboradores (`Nome; Cargo; E-mail; Telefone`), selecionar opcionalmente as fotos com o nome de cada colaborador e clicar em **Gerar e baixar .zip**. O `.zip` contém uma pasta por colaborador com `Assinatura.png`, `Assinatura.html` e `WhatsApp.png`.
3. **Padronização automática das fotos:** botão **✨ Padronizar foto automaticamente** que remove o fundo da foto (via MediaPipe Selfie Segmenter), aplica um fundo padrão da marca (*Azul éleve degradê*, *Azul escuro* ou *Gelo claro*) e equilibra brilho, contraste e saturação automaticamente (com controles manuais de ajuste fino).

## Arquivos

```text
eleve-brand-studio/
├── index.html              ← ARQUIVO FINAL (único). É este que vai no AI Studio / publicação.
├── build.ps1               ← Gera o index.html a partir do template + imagens
├── src/template.html       ← Código-fonte editável (layout, cores, posições do texto)
├── assets/
│   ├── fundo-assinatura.jpg   (1024x338 – arte oficial da assinatura)
│   └── fundo-whatsapp.jpg     (1024x1024 – arte oficial do WhatsApp)
└── _versao-anterior/       ← Versão anterior guardada como backup
```

## Como atualizar

1. **Trocar uma arte:** substitua o arquivo em `assets/`, mantendo o mesmo nome e tamanho.
2. **Mudar a posição, o tamanho ou a cor do texto:** edite o bloco `CONFIGURAÇÃO` no início do `<script>` em `src/template.html` (`TXT_SIG`, `TXT_WA`, `COR`, `SLOT`, `FUNDOS_FOTO`).
3. **Gerar o `index.html` novo:** clique com o botão direito em `build.ps1` e escolha **Executar com o PowerShell**,
   ou rode: `powershell -ExecutionPolicy Bypass -File build.ps1`
4. **Publicar:** cole o conteúdo do `index.html` no app do AI Studio e publique de novo.
