# Design Gráfico, Figma, Photoshop e Arte Programática

Fluxos práticos para direção de arte em UI, peças gráficas, pós-produção de imagem, tipografia de estúdio e geração programática de criativos em escala.

---

## 1. Quando usar qual ferramenta

| Demanda | Ferramenta principal | Apoio | Por quê |
|---|---|---|---|
| Design System, UI kit, telas e protótipos | **Figma** (direto no navegador ou desktop) | Batch Styler, Design Lint, Figma MCP (opcional) | Variáveis, auto-layout, criação direta na tela e handoff rápido |
| Wireframe rápido e exploração inicial | **Figma Make** · **UX Pilot** | Figma Variables | Explora estrutura antes de polir direção de arte |
| Composição fotográfica, key visual, retoque e impressão | **Photoshop** (UXP) | Generative Fill/Expand, Seam/ComfyUI | Controle de camada, máscara, luz, grão e CMYK |
| Mockups em escala (embalagem, tela, papelaria) | **Photoshop** + **MockupBatch** | Smart Objects | Troca artes em lote mantendo iluminação e perspectiva |
| Upscale para impressão e tratamento tonal | **Topaz Gigapixel** · **Nik Collection / Luminar Neo** | Photoshop | Preserva detalhe fino e dá unidade cromática/fotográfica |
| Capas, OG images, cards sociais em lote (10–500 peças) | **Satori** (HTML/CSS → SVG/PNG) | Fontshare + tokens OKLCH | Gera PNG/SVG determinístico via código com a mesma direção de arte |

---

## 2. Figma: criação direta no navegador, tokens e handoff

Você **não precisa de MCP** para trabalhar no Figma: o agente pode abrir o arquivo direto no navegador (ou no app desktop), criar frames, aplicar Auto Layout, montar componentes, ajustar tipografia/cores/espaçamentos e exportar os assets diretamente no canvas.

### Fluxo direto no navegador (padrão sem MCP)
- **Criar e iterar no canvas:** abra o projeto no Figma web, crie frames na proporção certa (desktop `1440px`, mobile `390px`, feed `1080×1350`, Reels `1080×1920`), organize tudo em **Auto Layout** e nomeie camadas de forma semântica (`Hero / Headline`, `Card / CTA`).
- **Variáveis e estilos em 3 camadas:** configure *primitivas* (escala OKLCH/hex), *semânticas* (`surface`, `ink`, `accent`, `border`) e *componentes* (`button-bg`) direto no painel **Local Variables** para manter consistência.
- **Inspeção visual em tempo real:** valide hierarquia, margem segura e contraste olhando o canvas renderizado (inclusive em zoom 100% e miniatura) antes de exportar PNG/SVG ou passar para código.
- **Quando o usuário precisa logar:** peça apenas o login na aba do navegador e siga operando no arquivo normalmente.

### Figma MCP (`mcp.figma.com/mcp`) — opcional para handoff em código
Se o MCP estiver conectado, use como atalho complementar para leitura estruturada no código:
- **Design → Código (`design-to-code`):** ler variáveis e nós selecionados e mapear 1:1 para o `@theme` do Tailwind v4 ou CSS tokens.
- **Especificação viva (`spec` → `DESIGN.md`):** exportar documentação de tokens e anatomia de componentes a partir da biblioteca do Figma.

### Plugins essenciais de produtividade e QA
- **Batch Styler:** renomeia, reescala e atualiza dezenas de estilos de texto e cor de uma vez (ideal ao testar outra família tipográfica ou paleta inteira).
- **Design Lint:** auditoria pré-handoff — encontra cores soltas fora de variável, raios inconsistentes, fontes não registradas e espaçamentos fora da escala antes de mandar para código.
- **Figma Make / UX Pilot:** bons para destravar fluxo e estrutura; nunca publique o primeiro output visual sem aplicar direção de arte própria e a revisão de [`composicao-diagramacao.md`](composicao-diagramacao.md).

---

## 3. Photoshop: UXP, Composição Generativa e Pós-produção

### Arquitetura e fluxo não-destrutivo
- Trabalhe sempre em **Smart Objects** e camadas de ajuste (Curves, Selective Color, Grain em overlay 50% gray) para qualquer texto, cor ou arte poder ser trocada depois.
- Prefira plugins na arquitetura **UXP** (nativa e suportada nas versões atuais do Photoshop; evite scripts CEP legados).

### Extensão de cena, relighting e IA em camadas
- **Generative Fill / Expand (Firefly + modelos parceiros como FLUX):** use para estender enquadramento (dar respiro na direção do olhar para encaixar título), remover distrações e harmonizar bordas — sempre em camada separada com máscara editável.
- **Seam / Astria (ComfyUI dentro do Photoshop):** quando precisar de controle fino de estilo, consistência de produto ou LoRA específico direto nas camadas do PSD sem sair do arquivo.
- **MockupBatch:** automatize a renderização de 20–100 variações trocando o Smart Object de vários templates `.psd` de uma vez.

### Acabamento editorial e impressão
- **Topaz Gigapixel:** amplie fotografias ou renders antes de fechar arquivo em 300 DPI para impressão ou outdoor.
- **Nik Collection / Luminar Neo:** finalize atmosfera, contraste tonal e granulação de filme para integrar foto, 3D e elementos gerados sob a mesma luz.
- **Fechamento gráfico:** verifique perfil de cor (sRGB para tela; CMYK ISO Coated v2 / GRACoL para gráfica), sangria (3–5 mm) e margem de segurança de texto.

---

## 4. Tipografia autoral e Cores OKLCH

### Onde buscar fontes com personalidade (e licença clara)
- **Fontshare** (Indian Type Foundry — gratuitas para uso comercial): `Clash Display`, `Cabinet Grotesk`, `Satoshi`, `Switzer`, `General Sans`, `Boska`, `Zodiak`, `Erode`, `Sentient`.
- **Uncut** e **Velvetyne**: tipografias open-source expressivas para display, editorial, cultura e tecnologia.
- **Regra de pareamento:** 1 fonte **Display** com caráter (usada com parcimônia em títulos e números-chave) + 1 fonte **Sans/Serif de leitura** limpa para corpo + 1 **Mono** opcional para dados/etiquetas. Evite usar apenas `Inter` ou `Poppins` em 100% da peça.

### Paletas em OKLCH
Use o espaço **OKLCH** (`oklch(L C H)`) ao projetar paletas no código e na ponte Figma ↔ CSS:
- `L` (Lightness `0–1`): controla contraste real — um azul e um amarelo com o mesmo `L` têm o mesmo peso visual.
- `C` (Chroma `0–0.4`): mantém superfícies neutras com chroma baixíssimo (`0.005–0.015`) e reserva chroma alto (`0.15–0.24`) apenas para o acento principal.
- `H` (Hue `0–360`): permite derivar toda a paleta neutra com um leve toque da cor da marca (evitando cinza morto).

---

## 5. Arte programática em escala com Satori

Quando uma campanha precisa de dezenas de capas, Open Graph images (`1200×630`), thumbnails ou cards de dados com a mesma diagramação — sem abrir o Figma para cada variação — use **Satori** (HTML/CSS Flexbox → SVG → PNG via `@resvg/resvg-js` ou `next/og`):

```tsx
import satori from 'satori';
import { Resvg } from '@resvg/resvg-js';
import fs from 'node:fs';

const fontData = fs.readFileSync('./fonts/Switzer-Bold.ttf');

const svg = await satori(
  <div
    style={{
      width: '1200px',
      height: '630px',
      display: 'flex',
      flexDirection: 'column',
      justifyContent: 'space-between',
      padding: '64px',
      backgroundColor: '#121110',
      color: '#F3EFE6',
      fontFamily: 'Switzer',
    }}
  >
    <div style={{ fontSize: 20, letterSpacing: '0.12em', opacity: 0.7 }}>
      ESTUDO DE DIREÇÃO DE ARTE
    </div>
    <div style={{ fontSize: 72, lineHeight: 1.05, maxWidth: '82%' }}>
      Composição fora do centro vence template simétrico.
    </div>
  </div>,
  {
    width: 1200,
    height: 630,
    fonts: [{ name: 'Switzer', data: fontData, weight: 700, style: 'normal' }],
  },
);

const png = new Resvg(svg).render().asPng();
fs.writeFileSync('og-cover.png', png);
```

Cuidados com Satori:
- Suporta **Flexbox** (não CSS Grid completo) e exige `display: 'flex'` explícito em containers com múltiplos filhos.
- Carregue o arquivo `.ttf`/`.otf`/`.woff` real da fonte (Satori não usa fontes do sistema).
- Aplique as mesmas regras de [`composicao-diagramacao.md`](composicao-diagramacao.md): margem ≥ 6–8%, tensão fora do centro e hierarquia legível em miniatura.
