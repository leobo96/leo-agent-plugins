#!/bin/bash
set -e
cd /Users/leobo/Desktop/Repos/leo-agent-plugins

echo "=== Moving skills from leo-core-plugin/skills/ → leo-shared-core/skills/ ==="
git mv plugins/leo-core-plugin/skills/leo-repo-concepts plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-typescript-rules plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-agent-behavior-rules plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-skill-discovery-installer plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-engineer-roles plugins/leo-shared-core/skills/

echo "=== Moving skills from leo-orchestrator-skills/skills/ ==="
git mv plugins/leo-orchestrator-skills/skills/leo-product-idea-to-prd plugins/leo-product-ideate/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-prd-to-tracker-work plugins/leo-product-ideate/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-coder-spec-driven plugins/leo-product-code/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-orchestrator-playbook-steps plugins/leo-orchestrator-plan/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-orchestrator-sync-personal plugins/leo-orchestrator-plan/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-skill-policy-exec-refactor plugins/leo-orchestrator-plan/skills/

echo "=== Moving skills from leo-designer-skills/skills/ → leo-designer/skills/ ==="
git mv plugins/leo-designer-skills/skills/leo-design-canvas-spec plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-design-critique-review plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-ui-motion-rules plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-ui-prototype-design plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-user-journey-flow-design plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-ux-rules plugins/leo-designer/skills/

echo "=== Moving skills from leo-coder-skills/skills/ ==="
# → leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-serverless-backend plugins/leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-ddd-cqrs-backend plugins/leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-frontend-api-layer plugins/leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-react-component-rules plugins/leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-app-routing-rules plugins/leo-product-code/skills/
# → leo-product-code/skills/
git mv plugins/leo-coder-skills/skills/leo-debug-bug-fix-verification plugins/leo-product-code/skills/
# → leo-orchestrator-review/skills/
git mv plugins/leo-coder-skills/skills/leo-preflight-checks plugins/leo-orchestrator-review/skills/
# → leo-product-operate/skills/
git mv plugins/leo-coder-skills/skills/leo-write-support-articles plugins/leo-product-operate/skills/
# → leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-install-prerequisites plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-extract-components plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-create-tracker-issue plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-start-dev-servers plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-coding-principles plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-git-flow-release plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-retarget-branch plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-shell-command-safety plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-superpowers-stand-ins plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-write-team-messages plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-zod-schema-rules plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-satellite-app-handoff plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-ui-copy-storybook plugins/leo-shared-commands/commands/

echo "=== Moving skills from leo-reviewer-skills/skills/ ==="
# → leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-convention-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-ci-failure-fixer plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-frontend-load-speed plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-monorepo-health-check plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-test-suite-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-session-prompt-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-repo-declutter-cleanup plugins/leo-reviewer/skills/
# → leo-orchestrator-review/skills/
git mv plugins/leo-reviewer-skills/skills/leo-test-architecture-rules plugins/leo-orchestrator-review/skills/
# → leo-product-operate/skills/
git mv plugins/leo-reviewer-skills/skills/leo-analytics-tracking-audit plugins/leo-product-operate/skills/

echo "=== Moving commands from leo-shared-commands/commands/ → stays in leo-shared-commands/commands/ ==="
# These already in the right place, no move needed
# leo-add-rule, leo-branch-promotion-pr, leo-check-learnings,
# leo-curate-wiki, leo-find-enforcement-opportunities,
# leo-backport, leo-hotfix, leo-whats-next,
# leo-scaffold-backend-module, leo-ship, leo-sst-stage-ops,
# leo-handoff, leo-write-team-messages

# → leo-orchestrator-review/skills/ (from commands)
git mv plugins/leo-shared-commands/commands/leo-pr-hygiene-gate plugins/leo-orchestrator-review/skills/

echo "=== All moves complete ==="
find plugins -name SKILL.md -not -path '*/.claude-plugin/*' -not -path '*/node_modules/*' -not -path '*/evals/*' | sort
