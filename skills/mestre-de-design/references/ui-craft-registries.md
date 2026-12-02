# UI Craft, Micro-registries e Shaders em GPU

Como sair do "Tailwind + shadcn padrão" sem reescrever acessibilidade do zero — combinando fundação sólida, blocos de design engineering e texturas em GPU sob controle.

---

## 1. Mapa de decisão

| Camada | Ferramenta | Usar quando | Evitar quando |
|---|---|---|---|
| **Fundação acessível** | **shadcn/ui** + **Base UI** ou **Radix UI** | Qualquer app/site React que precise de modais, menus, tabs, selects acessíveis com código seu no repo | Usar o tema neutro padrão sem customizar tokens, tipografia e raio |
| **Tokens & cor** | **Tailwind CSS v4** (`@theme` + **OKLCH**) | Definir paleta perceptual, tipografia e escala em um único CSS | Misturar cores hex hardcoded fora do `@theme` |
| **Motion em componentes** | **Motion Primitives** (`motion/react`) | Blur reveal, cursor magnético, sliders infinitos, text morphs acessíveis | Empilhar 5 efeitos na mesma dobra |
| **Design engineering (shadcn)** | **Cult UI** | Componentes opinativos sobre shadcn com CLI e shadcn MCP | Copiar layout inteiro sem adaptar ao sistema do cliente |
| **Efeitos táteis e tipográficos** | **React Bits** | Text reveals, spotlights, overlays sutis, cursores reativos leves | Página institucional/formulário que precisa de zero distração |
| **Heros e blocos de impacto** | **Magic UI** · **Aceternity UI** | Um ponto focal dramático (hero, bento interativo, beam/marquee) | Colocar 3+ blocos "showroom" na mesma landing (vira catálogo de template) |
| **Catálogo curado single-file** | **21st.dev** · **Skiper UI** | Buscar referência pronta de alto craft para adaptar ao seu token system | Colar código bruto com fontes, sombras e tokens de outro projeto |
| **Shaders 2D / texturas GPU** | **Paper Shaders** (`paper.design`) | Vidro canelado, grão de papel, halftone CMYK, dithering, água sem peso de Three.js | Fundo animado em telas de leitura longa ou formulário denso |
| **Canvas WebGL interativo + MCP** | **Unicorn Studio** | Cenas WebGL 2D/3D reativas a cursor/scroll, integráveis via MCP em agentes | Quando CSS/SVG ou Paper Shaders já resolvem com 10× menos GPU |

---

## 2. Fundação: Tailwind v4 + OKLCH + Base UI / shadcn

Defina a identidade visual antes de puxar qualquer componente de registry. Em Tailwind v4, concentre tudo no `@theme` com **OKLCH** (luminosidade perceptual uniforme — mudar o matiz não quebra contraste):

```css
@import "tailwindcss";

@theme {
  /* Superfícies e tinta */
  --color-canvas: oklch(0.97 0.008 85);
  --color-surface: oklch(0.94 0.012 85);
  --color-ink: oklch(0.18 0.015 260);
  --color-ink-muted: oklch(0.45 0.015 260);

  /* Acento com luminosidade controlada */
  --color-accent: oklch(0.58 0.19 28);
  --color-accent-ink: oklch(0.98 0.005 85);

  /* Tipografia com contraste real */
  --font-display: "Instrument Serif", Georgia, serif;
  --font-sans: "Switzer", system-ui, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, monospace;

  /* Geometria intencional */
  --radius-card: 0.375rem;
  --radius-control: 0.25rem;
}
```

- **Base UI vs Radix UI:** prefira **Base UI** (`@base-ui-components/react`) em projetos novos que pedem controle fino de estado e composição limpa; mantenha **Radix UI** se o projeto já usa primitives Radix com shadcn.
- **Nunca** deixe `bg-zinc-950` + `border-zinc-800` + `Inter` como padrão — mapeie todo componente importado para os tokens semânticos (`bg-canvas`, `text-ink`, `bg-accent`).

---

## 3. Como usar micro-registries sem cara de template SaaS

1. **Regra do 1 elemento-assinatura:** escolha **no máximo um** componente de impacto (ex.: um shader do Paper Shaders no hero OU um texto reativo do React Bits OU um card tátil do Cult UI). Mantenha o resto da página calmo e disciplinado.
2. **Desmonte antes de publicar:** ao puxar um componente via `npx shadcn@latest add ...` (Motion Primitives, Cult UI, Magic UI, Aceternity, 21st.dev), remova imediatamente:
   - gradientes roxo/azul/ciano embutidos;
   - `backdrop-blur` desnecessário em cards comuns;
   - badges decorativos com emoji ou números falsos (`01 / 02 / 03` sem sequência real);
   - classes de cor hardcoded (`text-neutral-400`, `bg-purple-500`) — troque pelos tokens do `@theme`.
3. **Calibragem contra os 3 visuais-padrão de IA** (da skill `frontend-design`):
   - *(1) Creme quente (`#F4F1EA`) + serifada de alto contraste + acento terracota*
   - *(2) Quase-preto + um único acento verde-ácido ou vermelhão*
   - *(3) Estilo jornal/broadsheet com fios finos (`1px`), `border-radius: 0` e colunas densas*
   Todos os três funcionam quando o **brief pede**; quando o eixo está livre, não gaste sua escolha criativa caindo no piloto automático em um deles.

---

## 4. Shaders e WebGL leves: Paper Shaders & Unicorn Studio

### Paper Shaders (`@paper-design/shaders-react`)
Ideal para adicionar materialidade tátil (papel, vidro estriado, halftone, dithering, mesh gradient orgânico) sem montar um pipeline Three.js inteiro:

```tsx
import { MeshGradient } from '@paper-design/shaders-react';

export function HeroBackdrop() {
  const prefersReduced =
    typeof window !== 'undefined' &&
    window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  return (
    <MeshGradient
      className="absolute inset-0 -z-10"
      colors={['#141311', '#2B2621', '#B84A27', '#E6DFD3']}
      speed={prefersReduced ? 0 : 0.25}
      distortion={0.4}
    />
  );
}
```

### Unicorn Studio
- Use para composições WebGL em camadas (efeitos de lente, distorção por cursor, iluminação volumétrica) criadas visualmente e integradas ao app via embed/SDK ou **Unicorn Studio MCP**.
- Sempre defina **imagem estática de fallback** (poster) para dispositivos sem WebGL ou com `prefers-reduced-motion: reduce`, e pause o canvas quando sair da viewport (`IntersectionObserver`).

---

## 5. Limites de orçamento (performance e acessibilidade)

- **GPU:** no máximo **1 canvas WebGL/shader ativo simultaneamente** na viewport; limite `dpr` em `Math.min(window.devicePixelRatio, 2)`.
- **Movimento reduzido:** todo shader ou componente de Motion Primitives / React Bits deve congelar (`speed={0}`) ou virar transição simples de opacidade quando `prefers-reduced-motion: reduce` estiver ativo.
- **Foco e teclado:** componentes copiados de registries visuais frequentemente esquecem `focus-visible` e `aria-label` — valide navegação por `Tab` antes de entregar.
- **Microcopy intencional:** substitua todo texto placeholder de template ("Supercharge your workflow") por linguagem do universo real do produto, em voz ativa e específica ("Salvar alterações", não "Enviar").
