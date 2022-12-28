# Job Specializations
# Written by FireML (13/10/2022)

SpecializationCommand:
    type: command
    debug: false
    name: specialization
    description: Allows you to choose a Job Specialization.
    usage: /specialization [add/remove] [job]
    tab completions:
      1: add|remove
      2: <context.args.get[1].equals[add].if_true[<jobs.parse[name]>].if_false[<context.args.get[1].equals[remove].if_true[<player.flag[Specializations].if_null[<empty>]>].if_false[<empty>]>]>
    permission: poleis.user.specialization
    script:
    # Check if nothing was specified
    - if <context.args.size> == 0:
        - inventory open d:SpecializationGUI
        - stop
    # Check if arg 1 is empty
    - if <context.args.get[1].if_null[null]> == null:
        - inventory open d:SpecializationGUI
        - stop
    # Define the job so we don't need to repeat the tag
    - define job <context.args.get[2].if_null[null]>
    # If job wasn't specified, ask player to specify
    - if <[job]> == null:
        - narrate "<&c>Please specify a job"
        - stop
    # If server doesn't have the specified job, tell the player
    - if <jobs.parse[name].contains[<[job]>].not>:
        - narrate "<&c>This job doesn't exist"
        - stop
    # Get arg 1
    - choose <context.args.first>:
        # If it is "add", run this
        - case add:
            # Check if player is at the maximum specializations
            - if <player.flag[Specializations].size> == 3:
                - narrate "<&c>You have reached the maximum Specializations (3)"
                - stop
            # Check if the player is already specialized in this job
            - if <player.flag[Specializations].if_null[null].contains[<[job]>]>:
                - narrate "<&c>You are already specialized in this job"
                - stop
            # Add the job to the player's specializations
            - flag <player> Specializations:->:<[job]>
            - narrate "<&b>You are now specialized in <&6><[job]>"
        # If it is "remove", run this
        - case remove:
            # Check if the player has the specialization, if they don't, tell them
            - if <player.flag[Specializations].if_null[null].contains[<[job]>].not>:
                - narrate "<&c>You are not specialized in this job"
                - stop
            # Remove the job from the player's specializations
            - flag <player> Specializations:<-:<[job]>
            - narrate "<&b>You are no longer specialized in <&6><[job]>"

SpecializationGUI:
    type: inventory
    debug: false
    inventory: chest
    title: <&e>Choose your Specialization!
    gui: true
    procedural items:
    - determine SpecializationGUI_Empty
    slots:
    - [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty]
    - [SpecializationGUI_Empty] [SpecializationGUI_Adventurer] [SpecializationGUI_Aquanaut] [SpecializationGUI_Blacksmith] [SpecializationGUI_Builder] [SpecializationGUI_Chef] [SpecializationGUI_Digger] [SpecializationGUI_Farmer] [SpecializationGUI_Empty]
    - [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Hellwalker] [SpecializationGUI_Miner] [SpecializationGUI_Voidborn] [SpecializationGUI_Wizard] [SpecializationGUI_Woodcutter] [SpecializationGUI_Empty] [SpecializationGUI_Empty]
    - [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Info] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty]
    - [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty] [SpecializationGUI_Empty]

SpecializationAdd_Task:
    type: task
    debug: false
    script:
    - if <player.flag[Specializations].size> == 3:
        - narrate "<&c>You have reached the maximum Specializations (3)"
        - inventory close
        - stop
    # Check if the player is already specialized in this job
    - if <player.flag[Specializations].if_null[null].contains[<[job]>]>:
        - narrate "<&c>You are already specialized in this job"
        - inventory close
        - stop
    # Add the job to the player's specializations
    - flag <player> Specializations:->:<[job]>
    - narrate "<&b>You are now specialized in <&6><[job]>"

SpecializationRemove_Task:
    type: task
    debug: false
    script:
    # Check if the player has the specialization, if they don't, tell them
    - if <player.flag[Specializations].if_null[null].contains[<[job]>].not>:
        - narrate "<&c>You are not specialized in this job"
        - inventory close
        - stop
    # Remove the job from the player's specializations
    - flag <player> Specializations:<-:<[job]>
    - narrate "<&b>You are no longer specialized in <&6><[job]>"

JobSpecializationHandler:
    type: world
    debug: false
    events:
        ## Remove Specialization on Job Quit
        after jobs player leaves job:
        - if <player.flag[Specializations].if_null[null].contains[<context.job.name>]>:
            - flag <player> Specializations:<-:<context.job.name>
            - narrate "<&b>You are no longer specialized in <&6><context.job.name>"
        ## Add Specialization for Job
        on player left clicks item in SpecializationGUI:
        - ratelimit <player> 5t
        - stop if:<context.item.has_flag[Job].not>
        - if <player.current_jobs.parse[name].contains[<context.item.flag[Job]>].not>:
            - narrate "<&c>You must be in this job to specialize"
            - stop
        - define job <context.item.flag[Job]>
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_<[Job]>
        ## Remove Specialization for Job
        on player right clicks item in SpecializationGUI:
        - ratelimit <player> 5t
        - stop if:<context.item.has_flag[Job].not>
        - if <player.current_jobs.parse[name].contains[<context.item.flag[Job]>].not>:
            - narrate "<&c>You must be in this job to specialize"
            - stop
        - define job <context.item.flag[Job]>
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_<[Job]>
        ## Run the money event at top priority
        on jobs player earns money for job priority:-1:
        - stop if:<context.action.exists.not>
        - define job <context.job.name>
        # Check if player is specialized in this job
        - if <player.flag[specializations].if_null[null].contains[<[job]>]>:
            # Add a Multiplier if they are
            - if <player.job[<[job]>].level> < 25:
                - determine MONEY:<context.money.mul[1.02]>
                - stop
            - if <player.job[<[job]>].level> < 50:
                - determine MONEY:<context.money.mul[1.03]>
                - stop
            - if <player.job[<[job]>].level> < 75:
                - determine MONEY:<context.money.mul[1.04]>
                - stop
            - if <player.job[<[job]>].level> <= 75:
                - determine MONEY:<context.money.mul[1.05]>
                - stop
        ## Run the exp event at top priority
        on jobs player earns exp for job priority:-1:
        - stop if:<context.action.exists.not>
        - define job <context.job.name>
        # Check if player is specialized in this job
        - if <player.flag[specializations].if_null[null].contains[<[job]>]>:
            # Add a Multiplier if they are
            - if <player.job[<[job]>].level> < 25:
                - determine EXP:<context.experience.mul[1.02]>
                - stop
            - if <player.job[<[job]>].level> < 50:
                - determine EXP:<context.experience.mul[1.03]>
                - stop
            - if <player.job[<[job]>].level> < 75:
                - determine EXP:<context.experience.mul[1.04]>
                - stop
            - if <player.job[<[job]>].level> <= 75:
                - determine EXP:<context.experience.mul[1.05]>
                - stop

SpecializationChecker:
    type: procedure
    debug: false
    definitions: input
    script:
    - choose <[input]>:
        - case Adventurer:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Aquanaut:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Blacksmith:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Builder:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Chef:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Digger:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Farmer:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Hellwalker:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Miner:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Voidborn:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Wizard:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Woodcutter:
            - determine <player.flag[Specializations].if_null[null].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>

SpecializationGUI_Adventurer:
    type: item
    debug: false
    material: leather_boots
    display name: <&a>Adventurer
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Adventurer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Adventurer

SpecializationGUI_Aquanaut:
    type: item
    debug: false
    material: fishing_rod
    display name: <&color[#FFC0CB]>Aquanaut
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Aquanaut]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Aquanaut

SpecializationGUI_Blacksmith:
    type: item
    debug: false
    material: anvil
    display name: <&3>Blacksmith
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Blacksmith]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Blacksmith

SpecializationGUI_Builder:
    type: item
    debug: false
    material: brick_stairs
    display name: <&a>Builder
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Builder]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Builder

SpecializationGUI_Chef:
    type: item
    debug: false
    material: cooked_beef
    display name: <&3>Chef
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Chef]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Chef

SpecializationGUI_Digger:
    type: item
    debug: false
    material: diamond_shovel
    display name: <&6>Digger
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Digger]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Digger

SpecializationGUI_Farmer:
    type: item
    debug: false
    material: wooden_hoe
    display name: <&a>Farmer
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Farmer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Farmer

SpecializationGUI_Hellwalker:
    type: item
    debug: false
    material: lava_bucket
    display name: <&color[#FFC0CB]>Hellwalker
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Hellwalker]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Hellwalker

SpecializationGUI_Miner:
    type: item
    debug: false
    material: diamond_pickaxe
    display name: <&6>Miner
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Miner]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Miner

SpecializationGUI_Voidborn:
    type: item
    debug: false
    material: ender_pearl
    display name: <&color[#FFC0CB]>Voidborn
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Voidborn]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Voidborn

SpecializationGUI_Wizard:
    type: item
    debug: false
    material: enchanting_table
    display name: <&3>Wizard
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Wizard]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Wizard

SpecializationGUI_Woodcutter:
    type: item
    debug: false
    material: birch_log
    display name: <&6>Woodcutter
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Woodcutter]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Woodcutter

SpecializationGUI_Info:
    type: item
    debug: false
    material: paper
    display name: <&e>Specialization Information
    lore:
    - <empty>
    - <&b>When chosen, Job Specializations can
    - <&b>boost Job Income and EXP.
    - <&b>Here are the boosts you will gain<&co>
    - <empty>
    - <&b>Levels 1-25<&co> <&e>2<&pc> EXP and Income Boost
    - <&b>Levels 25-50<&co> <&e>3<&pc> EXP and Income Boost
    - <&b>Levels 50-75<&co> <&e>4<&pc> EXP and Income Boost
    - <&b>Levels 75+<&co> <&e>5<&pc> EXP and Income Boost

SpecializationGUI_Empty:
    type: item
    debug: false
    material: black_stained_glass_pane