JobBoostProc:
    type: procedure
    definitions: job|type
    script:
    ## Job Boosts
    - choose <[type]>:
        - case exp:
            - define value1 <placeholder[jobsr_user_boost_<[job]>_exp].mul[100]>
        - case money:
            - define value1 <placeholder[jobsr_user_boost_<[job]>_money].mul[100]>
        - default:
            - define value1 0
    ## Specializations
    - if <player.flag[specializations].if_null[null].contains[<[job]>]>:
        - if <player.job[<[job]>].level> < 25:
            - define value2 0.02
        - else if <player.job[<[job]>].level> < 50:
            - define value2 0.03
        - else if <player.job[<[job]>].level> < 75:
            - define value2 0.04
        - else if <player.job[<[job]>].level> >= 75:
            - define value2 0.05
        - else:
            - define value2 0
    ## Determine
    - define finalvalue <[value1].add[<[value2]>]>
    - determine <[finalvalue]>

JobIncomeProgression:
    type: procedure
    debug: false
    definitions: value|job
    script:
    - define formula <[value].mul[<element[0.01].mul[<player.job[<[job]>].level>].add[1]>]>
    - define boosts <proc[JobBoostProc].context[<[job]>|money]>
    - determine <[formula].mul[<[boosts].add[1]>]>