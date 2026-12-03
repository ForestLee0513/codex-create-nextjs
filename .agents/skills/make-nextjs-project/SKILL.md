---
name: make-nextjs-project
description: Implement requested pages and features in a Next.js app, or offer to scaffold one in the current workspace with create-next-app before continuing.
metadata:
  short-description: Build or scaffold a Next.js project
---

# Make Next.js Project

Use this skill when the user asks to build or modify a web page or feature in this workspace.

## Start by identifying the workspace

1. Inspect the workspace root before editing. Treat it as an existing Next.js project when its `package.json` declares `next` and the project has a Next.js app or pages entry point. A folder name or an `AGENTS.md` mentioning Next.js is not sufficient evidence by itself.
2. If it is not already a Next.js project, ask whether the user wants a Next.js app created in the current workspace before doing project implementation. Explain that this will run `npx create-next-app .` in the current path. Wait for an explicit yes; if declined, stop the Next.js implementation workflow.
3. After the user agrees, run exactly `npx create-next-app .` from the workspace root and complete its prompts using the user's choices. Do not add `--force` or remove, overwrite, or relocate existing files to get past a conflict. If the command reports that existing files prevent scaffolding, stop and explain the conflict so the user can choose how to proceed.
4. After scaffolding succeeds, inspect the generated files and instructions, including any generated `AGENTS.md`, package scripts, and installed framework documentation. Then continue with the user's original request in the newly created app. Do not stop after creating the scaffold if the original request also asked for a page or feature.
5. For an existing Next.js project, continue directly with the requested implementation.

## Read preparation and project guidance

- Read [`agent/README.md`](../../../agent/README.md) for the user's pre-work checklist and expected wireframe/API materials when it exists.
- Read the workspace root `AGENTS.md` and follow its instructions.
- If `agent/project.md` exists, read it for shared conventions and its map of detailed guides. Read the relevant guide(s) from `agent/docs/` before changing those areas. In this repository those guides are `api-layer.md`, `app-router.md`, `components.md`, `lib.md`, `providers.md`, and `styles.md`.
- Keep existing project Markdown guides canonical. Read and link to them where useful instead of copying their full contents into this skill.
- Read the relevant installed Next.js docs under `node_modules/next/dist/docs/` before using framework APIs; follow version-specific guidance and deprecation notices.

## Implement the request

- Check whether a wireframe is available for each requested page. Follow the root `AGENTS.md` for asking about missing wireframes and for implementation boundaries.
- When an API integration is needed, use the repository's documented OpenAPI-fetch workflow and only integrate contracts that can be verified. If fetching fails, request fallback API material as directed by `AGENTS.md`.
- Follow the project's package manager, code organization, language, import, styling, and environment conventions when documented. Avoid inventing project conventions when setting up a fresh app; use the generated project configuration and the user's choices.
- Build responsive layouts and add interactions or animation when they support the requested experience.
- Follow the project's verification instructions. Do not claim checks that were not run.

## Finish

Summarize the scaffold or implementation, key files changed, and verification performed. Mention any missing input or setup conflict that prevented completion.
