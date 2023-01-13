JobIncomeProgression:
    type: procedure
    debug: false
    definitions: value|job
    script:
    - determine <[value].mul[<element[0.01].mul[<player.job[<[job]>].level>].add[1]>]>