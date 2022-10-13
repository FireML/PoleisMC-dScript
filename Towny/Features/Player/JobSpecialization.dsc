# Job Specializations
# Written by FireML (13/10/2022)

SpecializationCommand:
    type: command
    name: specialization
    description: Allows you to choose a Job Specialization.
    usage: /specialization
    tab completions:
      1: add|remove
      2: <context.args.get[1].equals[add].if_true[<jobs.parse[name]>].if_false[<context.args.get[1].equals[remove].if_true[<player.flag[Specializations].if_null[<empty>]>].if_false[<empty>]>]>
    permission: poleis.user.specialization
    script:
    - if <context.args.size> == 0:
        - narrate "<&b>Usage<&co> <&a>/<context.alias> add/remove"
        - stop
    - if <context.args.get[1].if_null[null]> == null:
        - narrate "<&b>Usage<&co> <&a>/<context.alias> add/remove"
        - stop
    - define job <context.args.get[2].if_null[null]>
    - if <[job]> == null:
        - narrate "<&c>Please specify a job"
        - stop
    - if <jobs.parse[name].contains[<[job]>].not>:
        - narrate "<&c>This job doesn't exist"
        - stop
    - choose <context.args.first>:
        - case add:
            - if <player.flag[Specializations].size> == 3:
                - narrate "<&c>You have reached the maximum Specializations (3)"
                - stop
            - if <player.flag[Specializations].if_null[null].contains[<[job]>]>:
                - narrate "<&c>You are already specialized in this job"
                - stop
            - flag <player> Specializations:->:<[job]>
            - narrate "<&b>You are now specialized in <&6><[job]>"

        - case remove:
            - if <player.flag[Specializations].if_null[null].contains[<[job]>].not>:
                - narrate "<&c>You are not specialized in this job"
                - stop
            - flag <player> Specializations:<-:<[job]>
            - narrate "<&b>You are no longer specialized in <&6><[job]>"

        - default:
            - narrate "<&b>Usage<&co> <&a>/<context.alias> add/remove"

JobSpecializationHandler:
    type: world
    events:
        # Run the money event at top priority
        on jobs player earns money for job priority:-1:
        # Check if player is specialized in this job
        - if <player.flag[specializations].if_null[null].contains[<context.job.name>]>:
            # Add a 50% Multiplier if they are
            - determine MONEY:<context.money.mul[1.5]>
        # Run the exp event at top priority
        on jobs player earns exp for job priority:-1:
        # Check if player is specialized in this job
        - if <player.flag[specializations].if_null[null].contains[<context.job.name>]>:
            # Add a 50% Multiplier if they are
            - determine EXP:<context.experience.mul[1.5]>