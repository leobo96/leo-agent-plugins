#!/bin/bash
set -e
cd /Users/leobo/Desktop/Repos/leo-agent-plugins

echo "=== Moving skills from leo-core-plugin/skills/ → leo-shared-core/skills/ ==="
git mv plugins/leo-core-plugin/skills/leo-shared-core-repo-concepts plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-product-eng-typescript-rules plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-shared-core-agent-behavior-rules plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-skill-discovery-installer plugins/leo-shared-core/skills/
git mv plugins/leo-core-plugin/skills/leo-shared-core-engineer-roles plugins/leo-shared-core/skills/

echo "=== Moving skills from leo-orchestrator-skills/skills/ ==="
git mv plugins/leo-orchestrator-skills/skills/leo-product-pm-idea-to-prd plugins/leo-product/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-product-pm-prd-to-tracker-work plugins/leo-product/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-product-eng-coder-spec-driven plugins/leo-product/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-tech-lead-orchestrator-playbook-steps plugins/leo-tech-lead/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-tech-lead-orchestrator-sync-personal plugins/leo-tech-lead/skills/
git mv plugins/leo-orchestrator-skills/skills/leo-tech-lead-skill-policy-exec-refactor plugins/leo-tech-lead/skills/

echo "=== Moving skills from leo-designer-skills/skills/ → leo-designer/skills/ ==="
git mv plugins/leo-designer-skills/skills/leo-product-design-canvas-spec plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-product-design-reviewer-critique-review plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-product-design-ui-motion-rules plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-product-design-ui-prototype-design plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-product-design-user-journey-flow-design plugins/leo-designer/skills/
git mv plugins/leo-designer-skills/skills/leo-product-design-ux-rules plugins/leo-designer/skills/

echo "=== Moving skills from leo-coder-skills/skills/ ==="
# → leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-serverless-backend plugins/leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-ddd-cqrs-backend plugins/leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-frontend-api-layer plugins/leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-react-component-rules plugins/leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-app-routing-rules plugins/leo-product/skills/
# → leo-product/skills/
git mv plugins/leo-coder-skills/skills/leo-product-qa-debug-bug-fix-verification plugins/leo-product/skills/
# → leo-orchestrator-review/skills/
git mv plugins/leo-coder-skills/skills/leo-product-eng-preflight-checks plugins/leo-orchestrator-review/skills/
# → leo-product-operate/skills/
git mv plugins/leo-coder-skills/skills/leo-product-operate-write-support-articles plugins/leo-product-operate/skills/
# → leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-install-prerequisites plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-product-eng-extract-components plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-product-pm-create-tracker-issue plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-start-dev-servers plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-product-eng-coding-principles plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-platform-git-flow-release plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-platform-retarget-branch plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-shell-command-safety plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-platform-self-superpowers-stand-ins plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-write-team-messages plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-product-eng-zod-schema-rules plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-product-eng-satellite-app-handoff plugins/leo-shared-commands/commands/
git mv plugins/leo-coder-skills/skills/leo-ui-copy-storybook plugins/leo-shared-commands/commands/

echo "=== Moving skills from leo-reviewer-skills/skills/ ==="
# → leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-eng-reviewer-convention-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-eng-ci-failure-fixer plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-eng-reviewer-frontend-load-speed plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-dev-ex-monorepo-health-check plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-qa-test-suite-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-dev-ex-session-prompt-audit plugins/leo-reviewer/skills/
git mv plugins/leo-reviewer-skills/skills/leo-dev-ex-repo-declutter-cleanup plugins/leo-reviewer/skills/
# → leo-orchestrator-review/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-qa-test-architecture-rules plugins/leo-orchestrator-review/skills/
# → leo-product-operate/skills/
git mv plugins/leo-reviewer-skills/skills/leo-product-operate-analytics-tracking-audit plugins/leo-product-operate/skills/

echo "=== Moving commands from leo-shared-commands/commands/ → stays in leo-shared-commands/commands/ ==="
# These already in the right place, no move needed
# leo-dev-ex-add-rule, leo-branch-promotion-pr, leo-check-learnings,
# leo-curate-wiki, leo-dev-ex-find-enforcement-opportunities,
# leo-platform-backport, leo-product-operate-hotfix, leo-whats-next,
# leo-product-eng-scaffold-backend-module, leo-platform-ship, leo-platform-sst-stage-ops,
# leo-handoff, leo-write-team-messages

# → leo-orchestrator-review/skills/ (from commands)
git mv plugins/leo-shared-commands/commands/leo-product-eng-pr-hygiene-gate plugins/leo-orchestrator-review/skills/

echo "=== All moves complete ==="
find plugins -name SKILL.md -not -path '*/.claude-plugin/*' -not -path '*/node_modules/*' -not -path '*/evals/*' | sort
