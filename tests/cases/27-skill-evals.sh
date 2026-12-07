# sourced by tests/run.sh; uses its helpers and variables
echo "== skill evals"
for p in "${SKILL_PLUGINS[@]}"; do
  for kind in skills commands; do
    while IFS= read -r skill_dir; do
      [[ -z "$skill_dir" ]] && continue
      skill="$(basename "$skill_dir")"
      if [[ ! -d "$skill_dir/eval" ]]; then
        bad "$skill: missing eval/"
        continue
      fi
      any=0
      for eval_file in "$skill_dir"/eval/*-eval.sh; do
        [[ -e "$eval_file" ]] || continue
        any=1
        if bash "$eval_file" >"$WORK/skill-eval.log" 2>&1; then
          ok "eval $skill/$(basename "$eval_file")"
          tail -1 "$WORK/skill-eval.log"
        else
          bad "eval $skill/$(basename "$eval_file") (exit $?)"
          cat "$WORK/skill-eval.log"
        fi
      done
      [[ $any -eq 1 ]] || bad "$skill: eval/ holds no *-eval.sh"
    done < <(find "$p/$kind" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
  done
done
