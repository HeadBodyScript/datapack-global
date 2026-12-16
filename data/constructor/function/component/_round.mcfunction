# requires: #scaling RETURN = `value` * 1000
# rounds it to `value` * 100. Reading 0.29 with a scale of 100 gives 28, because decimals are not exact
scoreboard players operation #scaling RETURN += #5 CONST
scoreboard players operation #scaling RETURN /= #10 CONST
