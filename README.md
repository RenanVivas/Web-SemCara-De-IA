# Web Sem Cara de IA — biblioteca de skills de UI Craft, design gráfico, motion, 2D, 3D e Godot

Skills e agente para Claude Code, OpenBot, Cursor e outros agentes de código que transformam pedidos
como "faz um post", "anima esse site", "audita esse design system", "cria uma cena 3D" ou "monta isso no Godot" em
entregas com direção de arte — e sem a cara genérica de "feito por IA".

## O que tem aqui

| Caminho | O que é |
|---|---|
| [`skills/mestre-de-design/`](skills/mestre-de-design/SKILL.md) | **Agente Mestre de Design**: orquestra composição, UI Craft, Figma/Photoshop, engenharia reversa, motion, 2D, 3D, vídeo e Godot; trabalha em 2 passes e verifica a entrega |
| ├─ [`references/composicao-diagramacao.md`](skills/mestre-de-design/references/composicao-diagramacao.md) | Tensão fora do centro, regra dos terços, espaço do olhar, margem, título × parágrafo |
| ├─ [`references/anti-slop.md`](skills/mestre-de-design/references/anti-slop.md) | Impeccable, taste-skill, Emil Kowalski skills e lista de sinais de "AI slop" |
| ├─ [`references/ui-craft-registries.md`](skills/mestre-de-design/references/ui-craft-registries.md) | shadcn/ui, Base UI, Tailwind v4 (OKLCH), Motion Primitives, Cult UI, React Bits, Magic/Aceternity UI, 21st.dev, Paper Shaders, Unicorn Studio |
| ├─ [`references/design-grafico-figma-photoshop.md`](skills/mestre-de-design/references/design-grafico-figma-photoshop.md) | Figma (criação direta no navegador ou MCP opcional), Batch Styler, Design Lint, Photoshop UXP + Generative Fill/Seam/MockupBatch, Fontshare, OKLCH e Satori |
| ├─ [`references/engenharia-reversa-inspecia.md`](skills/mestre-de-design/references/engenharia-reversa-inspecia.md) | Protocolo ético com InspecIA (`DESIGN.md` + motion) e auditoria de design system em 5 blocos |
| ├─ [`references/video-programatico.md`](skills/mestre-de-design/references/video-programatico.md) | HyperFrames, Remotion e Whisper (legendas) |
| ├─ [`references/3d-web.md`](skills/mestre-de-design/references/3d-web.md) | Three.js r187, React Three Fiber, drei, Rapier, Theatre.js, gltf-transform |
| ├─ [`references/motion-2d.md`](skills/mestre-de-design/references/motion-2d.md) | Rive, Lottie/dotLottie, PixiJS v8, Spine, Krita, OpenToonz |
| ├─ [`references/godot.md`](skills/mestre-de-design/references/godot.md) | Godot 4.7: animação, AnimationTree, Tween, pipeline Blender → Godot, export web, MCP |
| └─ [`references/animacao-personagem.md`](skills/mestre-de-design/references/animacao-personagem.md) | Alternativas gratuitas ao Cascadeur: Blender, Mixamo, Mesh2Motion, DeepMotion, Plask, FreeMoCap |
| [`skills/web-sem-cara-de-ia/`](skills/web-sem-cara-de-ia/SKILL.md) | Guia de decisão Three.js × GSAP × anime.js × Motion para sites |
| [`skills/vibecode-seguro/`](skills/vibecode-seguro/SKILL.md) | Protocolo spec-driven + auditoria de segurança de 9 pontos (antigo `SKILL Mestre.md`) |
| [`agents/mestre-de-design.md`](agents/mestre-de-design.md) | Subagente do Claude Code que usa a skill Mestre de Design |
| [`install.sh`](install.sh) | Instalador das skills e do agente |

## Instalação

```bash
git clone https://github.com/RenanVivas/Web-SemCara-De-IA.git
cd Web-SemCara-De-IA
./install.sh                   # copia para ~/.claude/skills e ~/.claude/agents
./install.sh --link            # alternativa: symlinks, `git pull` atualiza na hora
./install.sh --project         # alternativa: só no projeto atual (./.claude)
./install.sh --openbot --link  # instala skills em ~/.agents/skills (OpenBot / multi-agentes)
./install.sh --cursor --link   # instala skills em ~/.cursor/skills (ou ./.cursor com --project)
./install.sh --dest /caminho   # instala skills em um diretório customizado
```

Windsurf, Codex e afins: use `--agents` (`~/.agents/skills`) ou copie o `SKILL.md` desejado como `AGENTS.md` ou regra do
editor. ChatGPT/Gemini: cole o conteúdo no início da conversa.

## Ferramentas externas recomendadas

```bash
# Anti-slop / gosto visual
npx impeccable install
npx skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend"
npx skills@latest add emilkowalski/skills

# Vídeo programático
npx skills add heygen-com/hyperframes
npx skills add remotion-dev/skills

# Figma via MCP (opcional — dá pra operar direto no Figma pelo navegador sem MCP)
claude mcp add --transport http figma https://mcp.figma.com/mcp

# Godot via MCP
claude mcp add godot -e GODOT_PATH=/Applications/Godot.app/Contents/MacOS/Godot -- npx @coding-solo/godot-mcp
```

- **InspecIA** (`ElementLens`, `Cmd+Shift+L`): extensão Chrome local para extrair `DESIGN.md`, tokens e parâmetros de GSAP/Motion/Three.js de referências.
- **Blender:** MCP oficial do Blender Lab (add-on "MCP", Blender 5.1+).

## Mapa de ferramentas

| Área | Ferramentas |
|---|---|
| Composição e anti-slop | Impeccable, taste-skill, Emil Kowalski skills, processo em 2 passes |
| UI Craft & Shaders | shadcn/ui, Base UI, Tailwind v4 (OKLCH), Motion Primitives, Cult UI, React Bits, Magic UI, Aceternity UI, 21st.dev, Paper Shaders, Unicorn Studio |
| Design Gráfico, Figma & Photoshop | Figma (navegador/desktop + MCP opcional), Figma Make, UX Pilot, Batch Styler, Design Lint, Photoshop UXP, Generative Fill/Seam, MockupBatch, Topaz Gigapixel, Nik Collection, Fontshare, Satori |
| Engenharia Reversa & Auditoria | InspecIA (`DesignSystemExtractor`, `AdvancedMotionDetector`, `AnimationInspector`), auditoria em 5 blocos |
| Motion web | GSAP + ScrollTrigger, Lenis, anime.js v4, Motion (motion.dev) |
| 2D | Rive, Lottie/dotLottie, PixiJS v8, Spine, Krita, OpenToonz, Synfig |
| 3D web | Three.js, React Three Fiber, drei, Rapier, Theatre.js, Spline, gltf-transform |
| 3D e personagem | Blender, Mixamo, Mesh2Motion, DeepMotion, Plask, FreeMoCap |
| Jogos e interativo | Godot 4.7 (+ godot-mcp) |
| Vídeo | HyperFrames, Remotion, Whisper / whisper.cpp, FFmpeg |

## Créditos e fontes

- @ambrosiomkt — "4 ferramentas que uso pros meus sites não terem cara de IA" (base de `web-sem-cara-de-ia`)
- @miguelcandido.fbc — tutorial de HyperFrames, Impeccable, taste-skill, Remotion e Whisper
- @thiagor.designer — macetes de diagramação (base de `composicao-diagramacao.md`)
- Projetos: [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) ·
  [pbakaus/impeccable](https://github.com/pbakaus/impeccable) ·
  [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) ·
  [remotion-dev/remotion](https://github.com/remotion-dev/remotion) ·
  [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) ·
  [godotengine/godot](https://github.com/godotengine/godot) ·
  [Coding-Solo/godot-mcp](https://github.com/Coding-Solo/godot-mcp) ·
  [Mesh2Motion/mesh2motion-app](https://github.com/Mesh2Motion/mesh2motion-app) ·
  [freemocap/freemocap](https://github.com/freemocap/freemocap)
