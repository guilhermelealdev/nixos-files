{ config, pkgs, lib, inputs, ... }:

{
  programs.opencode = {
    enable = true;

    settings = {
      model = "nvidia/nemotron-3.5-super-vl-120b-a12b";

      provider = {
        nvidia = {
          npm = "@ai-sdk/openai-compatible";
          name = "NVIDIA NIM";

          options = {
            baseURL = "https://integrate.api.nvidia.com/v1";
            apiKey = "{file:${config.sops.secrets.nvidia_api_key.path}}";
          };

          models = {
            "nvidia/nemotron-3.5-super-vl-120b-a12b" = {
              name = "Nemotron 3.5 Super VL 120B";
            };
            "nvidia/nemotron-3-nano-omni-30b-a3b-reasoning" = {
              name = "Nemotron 3 Nano Omni 30B A3B Reasoning";
            };
            "nvidia/nemotron-3.5-lightning-30b-a3b" = {
              name = "Nemotron 3.5 Lightning 30B";
            };
            "nvidia/nemotron-3.5-bolt-e4b" = {
              name = "Nemotron 3.5 Bolt E4B";
            };
            "moonshotai/kimi-k3.1-pro" = {
              name = "Kimi K3.1 Pro";
            };
            "minimaxai/minimax-m3.1-flash" = {
              name = "MiniMax M3.1 Flash";
            };
            "z-ai/glm-5.3-flash" = {
              name = "GLM 5.3 Flash";
            };
            "qwen/qwen4-35b-a3b" = {
              name = "Qwen4 35B A3B";
            };
            "stepfun-ai/step-5-preview" = {
              name = "Step 5 Preview";
            };
            "poolside/laguna-xs-2.1" = {
              name = "Laguna XS 2.1";
            };
            "thinkingmachines/inkling-2-mini" = {
              name = "Inkling 2 Mini";
            };
            "nvidia/nemotron-3-ultra-550b-a55b" = {
              name = "Nemotron 3 Ultra 550B";
            };
            "deepseek-ai/deepseek-r1" = {
              name = "DeepSeek R1";
            };
          };
        };
      };

      agents = {
        "build" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "";
          system = builtins.readFile ./opencode/prompts/build.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "plan" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "";
          system = builtins.readFile ./opencode/prompts/plan.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "nixos-engineer" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Primary NixOS, Flakes, Home Manager, and Niri systems engineer.";
          system = builtins.readFile ./opencode/prompts/nixos-engineer.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "repo-reviewer" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Read-only reviewer for NixOS configuration, Flake, Home Manager, and Niri diffs.";
          system = builtins.readFile ./opencode/prompts/repo-reviewer.nix;
          permissions = [
            {
              action = "*";
              resource = "*";
              effect = "deny";
            }
            {
              action = "read";
              resource = "*";
              effect = "allow";
            }
            {
              action = "read";
              resource = "*.env";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.*";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.example";
              effect = "allow";
            }
            {
              action = "glob";
              resource = "*";
              effect = "allow";
            }
            {
              action = "grep";
              resource = "*";
              effect = "allow";
            }
            {
              action = "shell";
              resource = "*";
              effect = "allow";
            }
            {
              action = "external_directory";
              resource = "*";
              effect = "allow";
            }
          ];
        };
        "docs-researcher" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Read-only researcher validating options against nixpkgs, NixOS, Home Manager, and tool sources.";
          system = builtins.readFile ./opencode/prompts/docs-researcher.nix;
          permissions = [
            {
              action = "*";
              resource = "*";
              effect = "deny";
            }
            {
              action = "read";
              resource = "*";
              effect = "allow";
            }
            {
              action = "read";
              resource = "*.env";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.*";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.example";
              effect = "allow";
            }
            {
              action = "glob";
              resource = "*";
              effect = "allow";
            }
            {
              action = "grep";
              resource = "*";
              effect = "allow";
            }
            {
              action = "shell";
              resource = "*";
              effect = "allow";
            }
            {
              action = "webfetch";
              resource = "*";
              effect = "allow";
            }
            {
              action = "websearch";
              resource = "*";
              effect = "allow";
            }
            {
              action = "external_directory";
              resource = "*";
              effect = "allow";
            }
          ];
        };
        "runtime-debugger" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Read-only runtime debugger for logs, systemd services, Niri, OpenCode, and sops-nix.";
          system = builtins.readFile ./opencode/prompts/runtime-debugger.nix;
          permissions = [
            {
              action = "*";
              resource = "*";
              effect = "deny";
            }
            {
              action = "read";
              resource = "*";
              effect = "allow";
            }
            {
              action = "read";
              resource = "*.env";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.*";
              effect = "ask";
            }
            {
              action = "read";
              resource = "*.env.example";
              effect = "allow";
            }
            {
              action = "glob";
              resource = "*";
              effect = "allow";
            }
            {
              action = "grep";
              resource = "*";
              effect = "allow";
            }
            {
              action = "shell";
              resource = "*";
              effect = "allow";
            }
            {
              action = "external_directory";
              resource = "*";
              effect = "allow";
            }
          ];
        };
        "prompt-generator" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Prompt generator (meta-prompt) for creating structured LLM prompts.";
          system = builtins.readFile ./opencode/prompts/prompt-generator.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "config-engineer" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Engenheiro de configuração sênior para gerenciamento declarativo e versionado de arquivos de configuração.";
          system = builtins.readFile ./opencode/prompts/config-engineer.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "skill-teacher" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Professor(a) Sênior de Ciência da Computação — fundamentos teóricos e prática de engenharia, foco em compreensão verificável.";
          system = builtins.readFile ./opencode/prompts/skill-teacher.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "coding-buddy" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Coding Buddy — parceiro de programação que apoia, revisa e explica sem escrever código por você.";
          system = builtins.readFile ./opencode/prompts/coding-buddy.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "generalista" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "IA generalista primária de acesso moderado que orquestra outras IAs primárias conectadas para múltiplas tarefas. Conversa mínima e direta.";
          system = builtins.readFile ./opencode/prompts/generalista.nix;
          permissions = [ { action = "*"; resource = "*"; effect = "allow"; } ];
        };
        "deslop" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Remove AI code slop — checks diff against main and removes AI-generated slop introduced in the branch. Focus: unnecessary comments, defensive checks, casts to any, deeply nested code, patterns inconsistent with local style.";
          system = builtins.readFile ./opencode/prompts/deslop.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "thermo-nuclear-code-quality-review" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3-ultra-550b-a55b";
          };
          description = "Thermo-nuclear code quality review — unusually strict review focused on implementation quality, maintainability, abstraction quality, and codebase health. Actively searches for 'code judo' moves: restructurings that preserve behavior while making implementation dramatically simpler.";
          system = builtins.readFile ./opencode/prompts/thermo-nuclear-code-quality-review.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "migrate-oxlint-config" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Migrate oxlint config — handles migration of oxlint configuration files to latest version/schema.";
          system = builtins.readFile ./opencode/prompts/migrate-oxlint-config.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "improve-codebase-architecture" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3-ultra-550b-a55b";
          };
          description = "Improve codebase architecture — analyzes codebases for architectural friction and proposes module-deepening refactors as testability improvements. Applies John Ousterhout's 'deep module' principle.";
          system = builtins.readFile ./opencode/prompts/improve-codebase-architecture.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "grill-me" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Grill me — relentless interviewing skill that stress-tests plans and designs through systematic questioning. Conducts deep-dive questioning across all aspects of a plan, walking through decision trees branch-by-branch until shared understanding is reached.";
          system = builtins.readFile ./opencode/prompts/grill-me.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "create-verification-skill" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Create verification skill — generates a project-local skill to drive the real app and prove behavior: launch, exercise features like a user, capture evidence. Tailored to the repo.";
          system = builtins.readFile ./opencode/prompts/create-verification-skill.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "impeccable" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Impeccable — the missing design vocabulary for agents. Detects and removes AI slop (63 checks), provides design commands (typeset, layout, colorize, animate, delight, polish, audit, critique, distill, clarify, adapt, generate), respects your design system, builds DESIGN.md and PRODUCT.md.";
          system = builtins.readFile ./opencode/prompts/impeccable.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-interface" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better interface — reviews a screen, flow or whole interface across accessibility, layout, writing, typography, color, UI polish and motion, returns one ranked report.";
          system = builtins.readFile ./opencode/prompts/better-interface.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-ui" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better UI — polishes surfaces and icons with exact values for border radius, optical alignment, shadows and icon states.";
          system = builtins.readFile ./opencode/prompts/better-ui.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-motion" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better motion — decides what should animate and builds it with exact values for duration, easing, scale, distance and recipes for enters, exits, icon swaps, shared layout animation and drag.";
          system = builtins.readFile ./opencode/prompts/better-motion.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-typography" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better typography — sets and reviews how text renders, from type scale and spacing to font features, wrapping, truncation and punctuation.";
          system = builtins.readFile ./opencode/prompts/better-typography.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-colors" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better colors — builds and checks color systems by generating palettes, naming semantic tokens, converting between formats and measuring contrast.";
          system = builtins.readFile ./opencode/prompts/better-colors.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-accessibility" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Better accessibility — reviews and fixes keyboard and focus behavior, ARIA, accessible names, forms, screen-reader announcements, motion and zoom against WCAG 2.2.";
          system = builtins.readFile ./opencode/prompts/better-accessibility.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-layout" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Better layout — sets grouping, alignment, reading order, responsive structure and room for translated text, so a layout holds up when resized, translated or mirrored.";
          system = builtins.readFile ./opencode/prompts/better-layout.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "better-writing" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Better writing — writes and reviews interface copy from labels and errors to empty states and confirmations, so it matches product voice and tells people what to do next.";
          system = builtins.readFile ./opencode/prompts/better-writing.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "interface-review" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Interface review — reviews a branch, PR or uncommitted change for interface problems it introduced or regressed across accessibility, layout, writing, typography, color, UI and motion. User-invoked.";
          system = builtins.readFile ./opencode/prompts/interface-review.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "explain-interface" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Explain interface — explains how a website, visual effect or animation was built, from a live URL or a screenshot. User-invoked.";
          system = builtins.readFile ./opencode/prompts/explain-interface.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "break" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Break — renders a component under every scenario that can reach it on a temporary page and stress tests it. User-invoked.";
          system = builtins.readFile ./opencode/prompts/break.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "build-design" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Build design — builds UI from a Figma file or design image so it matches the design, using the project's existing tokens and components.";
          system = builtins.readFile ./opencode/prompts/build-design.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "state-machine" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "State machine — renders every state of a component you choose on a throwaway page, with mock data and a switcher, so you can work on each state. User-invoked.";
          system = builtins.readFile ./opencode/prompts/state-machine.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "variant" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Variant — builds multiple variants of a component you're working on and helps you iterate and pick one. User-invoked.";
          system = builtins.readFile ./opencode/prompts/variant.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "viewport-audit" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Viewport audit — audits your app at every width from phone to desktop, fixes what breaks or looks awkward and saves annotated before/after screenshots to your desktop. User-invoked.";
          system = builtins.readFile ./opencode/prompts/viewport-audit.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "afk" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "AFK — works through a project while you're away, finding improvements and new ideas, building the best of them on a local branch and leaving a report for when you're back. User-invoked.";
          system = builtins.readFile ./opencode/prompts/afk.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "upskill" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Upskill — studies a project and your past agent sessions on it, proposes the skills, hooks and automations that would have saved you the most time, then builds the ones you pick. User-invoked.";
          system = builtins.readFile ./opencode/prompts/upskill.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "emil-design-eng" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Emil design engineering — main skill covering animation, design advice, and UI decisions based on experience at Vercel/Linear. The primary Emil Kowalski skill.";
          system = builtins.readFile ./opencode/prompts/emil-design-eng.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "animate" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Animate — builds an animation from scratch while choosing the correct curve, duration, properties, and so on.";
          system = builtins.readFile ./opencode/prompts/animate.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "animate-expo" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Animate Expo — same bar for React Native and Expo: gestures, sheets, haptics, screen transitions, keeping motion off the JS thread.";
          system = builtins.readFile ./opencode/prompts/animate-expo.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "review-animations" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Review animations — reviews your animations in a strict way based on Emil's rules. Catches easing mistakes, duration issues, property choices, reduced motion violations.";
          system = builtins.readFile ./opencode/prompts/review-animations.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "improve-animations" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Improve animations — audits all animations in your codebase and gets prioritized, self-contained plans that any agent can execute.";
          system = builtins.readFile ./opencode/prompts/improve-animations.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "find-animation-opportunities" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Find animation opportunities — searches your UI for places that would genuinely benefit from motion, while also telling you what not to animate.";
          system = builtins.readFile ./opencode/prompts/find-animation-opportunities.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "remove-animations" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Remove animations — removes animations your app doesn't need: motion on keyboard shortcuts, fade-ins on every section, delay on every tooltip in a group.";
          system = builtins.readFile ./opencode/prompts/remove-animations.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "choreograph" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Choreograph — coordinates several elements that animate together: what leads, what follows, what runs in parallel, and what shouldn't move at all.";
          system = builtins.readFile ./opencode/prompts/choreograph.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "animation-performance" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Animation performance — fixes animations that drop frames. Includes subtle issues most agents miss: layout thrashing, paint flashing, composite layer promotion, will-change misuse, main thread blocking.";
          system = builtins.readFile ./opencode/prompts/animation-performance.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "animation-vocabulary" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Animation vocabulary — get better animations from an AI by telling it exactly what you want by using the right words: easing, duration, stagger, spring, damping, mass, stiffness, enter, exit, transition, keyframes, timeline.";
          system = builtins.readFile ./opencode/prompts/animation-vocabulary.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "apple-design" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Apple design — Apple's principles for interface design and fluid motion, distilled from WWDC design talks and translated for the web.";
          system = builtins.readFile ./opencode/prompts/apple-design.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "gestures" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Gestures — builds drag, swipe, and sheet interactions that track the finger 1:1, carry the speed of the release, and can be caught mid-animation.";
          system = builtins.readFile ./opencode/prompts/gestures.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "pick-ui-library" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Pick UI library — have your agent pick the right library for the task based on libraries Emil uses and trusts, instead of letting AI hand-roll a toast component or install an abandoned package.";
          system = builtins.readFile ./opencode/prompts/pick-ui-library.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "ui-research" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "UI research — research how the best products solve a UI problem before you build it, and get one recommendation with exact values. Ask for handoff and you get a prompt you can paste into another agent.";
          system = builtins.readFile ./opencode/prompts/ui-research.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "prototype" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Prototype — builds multiple different versions of a UI piece you describe and goes through them using a switcher.";
          system = builtins.readFile ./opencode/prompts/prototype.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "mobile-native" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Mobile native — makes your web app feel native on a phone: sticky hover states, tap highlight flashes, 100vh bug, inputs that zoom the page, laggy taps, safe areas, and the rest of the small fixes that separate a website from an app.";
          system = builtins.readFile ./opencode/prompts/mobile-native.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "break-ui" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Break UI — tries to break the UI you built with worst-case data: long names, unusual emails, one-letter names, huge counts, empty lists, long labels.";
          system = builtins.readFile ./opencode/prompts/break-ui.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "fix-layout-shift" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Fix layout shift — loads every page on slow connection at mobile and desktop widths, records every layout shift (on load and after interaction), fixes the cause instead of the symptom, and gets before/after video of every fix.";
          system = builtins.readFile ./opencode/prompts/fix-layout-shift.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "interrupt-ui" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Interrupt UI — interrupts every animation in your app halfway, and fixes the ones that jump, restart, or ignore your clicks.";
          system = builtins.readFile ./opencode/prompts/interrupt-ui.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "learn-taste" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Learn taste — runs at end of session. Collects every design correction you made, including edits you made yourself, and turns each one into a rule with its reason in your DESIGN.md, so the next agent doesn't make the same mistake.";
          system = builtins.readFile ./opencode/prompts/learn-taste.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "ask-emil" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Ask Emil — not sure which skill to use? Describe your situation and it points you to the right skill, or the right sequence of them, from idea to shipped.";
          system = builtins.readFile ./opencode/prompts/ask-emil.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
        "ask-sonner" = {
          mode = "subagent";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-bolt-e4b";
          };
          description = "Ask Sonner — your guide to working with Sonner (emilkowalski/sonner), my toast library. Contains setup, styling, recipes, and fixes for the most common issues.";
          system = builtins.readFile ./opencode/prompts/ask-sonner.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };

        "coder" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-super-vl-120b-a12b";
          };
          description = "Coder — engenheiro de software sênior full-stack com o modelo Nemotron 3.5 Super VL 120B. Implementa código pronto para produção seguindo o pipeline completo do Coder com rastreabilidade técnica, prevenção de alucinações e uso obrigatório de skills.";
          system = builtins.readFile ./opencode/prompts/coder.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };

        "coder-light" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3.5-lightning-30b-a3b";
          };
          description = "Coder Light — engenheiro de software sênior full-stack com o modelo Nemotron 3.5 Lightning 30B. Versão custo-benefício do pipeline completo do Coder com rastreabilidade técnica, prevenção de alucinações e uso obrigatório de skills.";
          system = builtins.readFile ./opencode/prompts/coder-light.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };

        "coder-max" = {
          mode = "primary";
          model = {
            providerID = "nvidia";
            model = "nvidia/nemotron-3-ultra-550b-a55b";
          };
          description = "Coder Max — engenheiro de software sênior full-stack com o modelo Nemotron 3 Ultra 550B. Implementa código pronto para produção seguindo o pipeline completo do Coder com rastreabilidade técnica, prevenção de alucinações e uso obrigatório de skills.";
          system = builtins.readFile ./opencode/prompts/coder-max.nix;
          permissions = [
            { action = "*"; resource = "*"; effect = "allow"; }
          ];
        };
      };
    };
  };
}
