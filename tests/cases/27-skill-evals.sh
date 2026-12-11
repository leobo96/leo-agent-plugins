# sourced by tests/run.sh; uses its helpers and variables
echo "== skill evals"
for p in "${SKILL_PLUGINS[@]}"; do
  for kind in skills commands; do
    while IFS= read -r skill_dir; do
      [[ -z "$skill_dir" ]] && continue
      skill="$(basename "$skill_dir")"
      # every skill gets the shared structural check; a skill with mechanics adds eval/*-eval.sh
      checks=("$SRC/tests/skill-structure-check.sh")
      for extra in "$skill_dir"/eval/*-eval.sh; do [[ -e "$extra" ]] && checks+=("$extra"); done
      for check_file in "${checks[@]}"; do
        if bash "$check_file" "$skill_dir" >"$WORK/skill-eval.log" 2>&1; then
          ok "eval $skill: $(basename "$check_file")"
          tail -1 "$WORK/skill-eval.log"
        else
          bad "eval $skill: $(basename "$check_file")"
          cat "$WORK/skill-eval.log"
        fi
      done
    done < <(find "$p/$kind" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
  done
done
