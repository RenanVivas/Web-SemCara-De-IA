# Engenharia Reversa Ética com InspecIA e Design System Audit

Use este protocolo **antes de criar** (para calibrar proporções, ritmo e motion a partir de sites referência) ou **ao herdar um projeto existente** (para documentar o sistema visual real sem adivinhação).

> **Regra ética central:** engenharia reversa serve para entender **mecânica** (escala tipográfica, ritmo de espaçamento, curvas de easing, gatilhos de scroll, contraste e densidade) — **nunca** para clonar layout, identidade de marca, copy ou assets proprietários de terceiros.

---

## 1. Motor do InspecIA (`ElementLens` — atalho `Cmd+Shift+L`)

Extensão Chrome 100% local acompanhada do `inspecia-preview-studio` (React 19 + Tailwind v4 + Motion). Módulos principais de extração (`src/lib/inspector/`):

| Módulo | O que extrai | Uso na direção de arte |
|---|---|---|
| `InspecIAEngine.ts` + `DOMInspector.ts` + `StyleExtractor.ts` | Árvore DOM limpa, papéis semânticos e estilos computados sem ruído herdado | Entender estrutura real de um componente sem abrir 20 abas do DevTools |
| `DesignSystemExtractor.ts` | Cores (marca, superfície, texto, borda, acento), escala tipográfica, espaçamento, border-radius, sombras, inventário de componentes e variáveis `:root` | Medir proporção real (ex.: razão H1/body, passos de spacing, contagem de cores) |
| `DesignSystemMarkdown.ts` | Exporta tudo em **Markdown (`DESIGN.md`)**, bloco `:root` CSS e extensão Tailwind | Alimentar o agente com dados reais em vez de descrições vagas |
| `AdvancedMotionDetector.ts` | Detecta e extrai parâmetros reais de **GSAP** (`ScrollTrigger`: `trigger`, `start`, `end`, `scrub`, `pin`, `SplitText`), **Motion / Framer Motion** (`spring` stiffness/damping/mass, `layoutId`), **Barba.js**, **Three.js / WebGL** (contexto, DPR, Spline/R3F) e **Smooth Scroll** (`Lenis`, `Locomotive`) | Descobrir *como* o ritmo de scroll e a física de mola funcionam na prática |
| `AnimationInspector.ts` + `MotionAndEffectsExtractor.ts` | Transições CSS, `@keyframes` passo a passo, Web Animations API e regras de pseudo-estados (`:hover`, `:focus-visible`, `:active`, `::before`/`::after`) | Calibrar duração (ms) e `cubic-bezier` de microinterações reais |
| `CodeGenerator.ts` | Gera código estrutural em React + Tailwind, React + CSS puro e HTML + CSS | Prototipar variações rapidamente no `inspecia-preview-studio` |
| `SvgSpriteResolver.ts` | Resolve sprites `<use href="...#id">` para SVGs inline autocontidos | Auditar tamanho, traço e construção de ícones próprios do projeto |

---

## 2. Protocolo em 4 passos: Referência → Reinterpretação Autoral

### Passo 1 — Capturar dados reais (InspecIA)
1. Abra o site referência no Chrome e ative o **InspecIA** (`Cmd+Shift+L`).
2. Rode o **Design System Extractor** para coletar as 7 abas (`colors`, `typography`, `spacing`, `components`, `motion`, `markdown`, `tokens`) e exporte o **`DESIGN.md`**.
3. Nos 1–2 momentos-chave (hero, seção com pin, botão principal), inspecione com o **AdvancedMotionDetector** e **AnimationInspector** para registrar:
   - duração e easing reais das entradas;
   - se há `ScrollTrigger` (`scrub`, `pin`, `start/end`) ou `Lenis`;
   - parâmetros de mola (`stiffness`, `damping`, `mass`) se usar Motion.

### Passo 2 — Auditar o projeto existente (5 blocos do `design-system-audit`)
Quando o trabalho for evoluir ou auditar uma base de código front-end que já existe (ignore backend, APIs, testes e `node_modules`):

1. **Fundamentos (Style Guide):** paleta (hex/OKLCH/vars e se há cores hardcoded soltas), famílias tipográficas/pesos/line-height/tracking, escala de espaçamento (4px/8px), raios de borda e sombras.
2. **Sistema de Layout:** grid/flexbox, larguras máximas e breakpoints reais encontrados no CSS/Tailwind.
3. **Biblioteca de Componentes (UI Kit):** anatomia e estados (`hover`, `focus`, `disabled`, `active`) de botões, cards, inputs, navbars, modais e badges — com snippets reais do código.
4. **Animações e Microinterações:** durações, easings, bibliotecas (GSAP, Motion, CSS `@keyframes`) e respeito a `prefers-reduced-motion`.
5. **Ícones e Assets Visuais:** biblioteca (Lucide, custom SVG), espessura de traço, tamanhos padrão e tratamento de imagem (`object-fit`, proporções).

### Passo 3 — Destilar mecânica (não copiar superfície)
Transforme o `DESIGN.md` extraído em **regras abstratas de proporção e ritmo**, descartando a estética da referência:

| O que levar como aprendizado | O que descartar obrigatoriamente |
|---|---|
| Razão de escala tipográfica (ex.: H1 4,5× o corpo, tracking negativo `-0.03em`) | As mesmas fontes comerciais ou identidade da marca |
| Ritmo de respiro (ex.: padding de seção `clamp(5rem, 10vw, 9rem)`) | Mesma disposição de blocos, seções e grid exato |
| Física de motion (ex.: `scrub: 1`, `power3.out` em 650 ms, stagger 60 ms) | Copy, headlines, badges e estrutura narrativa copiada |
| Número enxuto de tokens (ex.: 2 superfícies + 1 acento) | Fotos, ilustrações, SVGs, logos e paletas idênticas |

### Passo 4 — Reinterpretar em 2 passes (`frontend-design`)
1. **Passe 1 (Plano compacto antes do código):** defina para o brief real:
   - **Paleta:** 4–6 cores nomeadas (preferencialmente em OKLCH) derivadas do universo do cliente.
   - **Tipografia:** par Display + Corpo (+ Mono se houver dados) específico do assunto.
   - **Layout:** conceito em 1 frase + wireframe ASCII comparando a estrutura.
   - **Assinatura:** o **único** elemento memorável da página (hero interativo, shader tátil, transição de scroll ou peça tipográfica).
2. **Passe 2 (Autocrítica antes de codar):** compare o plano com a referência e com um prompt genérico parecido. Se alguma parte parecer clone da referência ou um dos 3 padrões genéricos de IA (ver [`ui-craft-registries.md`](ui-craft-registries.md)), revise e registre o porquê antes de escrever a primeira linha de código.

---

## 3. Checklist de entrega (Engenharia Reversa & Auditoria)

- [ ] Os valores documentados vêm do DOM/código real (via InspecIA ou leitura direta) — zero valores inventados.
- [ ] A peça nova tem identidade própria (paleta, tipografia, copy e composição independentes da referência).
- [ ] Nenhum SVG, logo, foto ou fonte proprietária da referência foi reaproveitado sem licença.
- [ ] Se houve auditoria de projeto existente, inconsistências reais (cores hardcoded, breakpoints divergentes, falta de tokens) foram listadas com recomendação prática.
