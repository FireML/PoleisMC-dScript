JobBoostProc:
    type: procedure
    debug: false
    definitions: job|type
    script:
    ## Job Boosts
    - if <player.current_jobs.parse[name].contains[<[job]>]>:
        - choose <[type]>:
            - case exp:
                - define value1 <placeholder[jobsr_user_boost_<[job]>_exp]>
            - case money:
                - define value1 <placeholder[jobsr_user_boost_<[job]>_money]>
            - default:
                - define value1 0
    - else:
        - define value1 0
    ## Specializations
    - if <player.flag[specializations].if_null[null].contains[<[job]>]>:
        - if <player.job[<[job]>].level.if_null[1]> < 25:
            - define value2 0.02
        - else if <player.job[<[job]>].level.if_null[1]> < 50:
            - define value2 0.03
        - else if <player.job[<[job]>].level.if_null[1]> < 75:
            - define value2 0.04
        - else if <player.job[<[job]>].level.if_null[1]> >= 75:
            - define value2 0.05
        - else:
            - define value2 0
    - else:
        - define value2 0
    ## Determine
    - define finalvalue <[value1].add[<[value2]>]>
    - determine <[finalvalue].if_null[0]>

JobIncomeProgression:
    type: procedure
    debug: false
    definitions: value|job
    script:
    # ((joblevel*(baseincome/100))+baseincome)
    # baseincome/100 *joblevel +baseincome
    - define formula <[value].div[100].mul[<player.job[<[job]>].level.if_null[1]>].add[<[value]>]>
    - define boosts <proc[JobBoostProc].context[<[job]>|money]>
    - determine <[formula].mul[<[boosts].add[1]>]>

JobEXPProgression:
    type: procedure
    debug: false
    definitions: value|job
    script:
    - define formula <[value]>
    - define boosts <proc[JobBoostProc].context[<[job]>|exp]>
    - determine <[formula].mul[<[boosts].add[1]>]>