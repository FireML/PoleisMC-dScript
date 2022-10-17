# Job Specializations
# Written by FireML (13/10/2022)

SpecializationCommand:
    type: command
    debug: false
    name: specialization
    description: Allows you to choose a Job Specialization.
    usage: /specialization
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
        - stop
    # Check if the player is already specialized in this job
    - if <player.flag[Specializations].if_null[null].contains[<[job]>]>:
        - narrate "<&c>You are already specialized in this job"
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
        - stop
    # Remove the job from the player's specializations
    - flag <player> Specializations:<-:<[job]>
    - narrate "<&b>You are no longer specialized in <&6><[job]>"

JobSpecializationHandler:
    type: world
    debug: false
    events:
        # Add Specialization for Adventurer
        on player left clicks SpecializationGUI_Adventurer in SpecializationGUI:
        - define job Adventurer
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Adventurer
        # Remove Specialization for Adventurer
        on player right clicks SpecializationGUI_Adventurer in SpecializationGUI:
        - define job Adventurer
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Adventurer
        # Add Specialization for Aquanaut
        on player left clicks SpecializationGUI_Aquanaut in SpecializationGUI:
        - define job Aquanaut
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Aquanaut
        # Remove Specialization for Aquanaut
        on player right clicks SpecializationGUI_Aquanaut in SpecializationGUI:
        - define job Aquanaut
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Aquanaut
        # Add Specialization for Blacksmith
        on player left clicks SpecializationGUI_Blacksmith in SpecializationGUI:
        - define job Blacksmith
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Blacksmith
        # Remove Specialization for Blacksmith
        on player right clicks SpecializationGUI_Blacksmith in SpecializationGUI:
        - define job Blacksmith
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Blacksmith
        # Add Specialization for Builder
        on player left clicks SpecializationGUI_Builder in SpecializationGUI:
        - define job Builder
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Builder
        # Remove Specialization for Builder
        on player right clicks SpecializationGUI_Builder in SpecializationGUI:
        - define job Builder
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Builder
        # Add Specialization for Chef
        on player left clicks SpecializationGUI_Chef in SpecializationGUI:
        - define job Chef
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Chef
        # Remove Specialization for Chef
        on player right clicks SpecializationGUI_Chef in SpecializationGUI:
        - define job Chef
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Chef
        # Add Specialization for Digger
        on player left clicks SpecializationGUI_Digger in SpecializationGUI:
        - define job Digger
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Digger
        # Remove Specialization for Digger
        on player right clicks SpecializationGUI_Digger in SpecializationGUI:
        - define job Digger
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Digger
        # Add Specialization for Farmer
        on player left clicks SpecializationGUI_Farmer in SpecializationGUI:
        - define job Farmer
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Farmer
        # Remove Specialization for Farmer
        on player right clicks SpecializationGUI_Farmer in SpecializationGUI:
        - define job Farmer
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Farmer
        # Add Specialization for Hellwalker
        on player left clicks SpecializationGUI_Hellwalker in SpecializationGUI:
        - define job Hellwalker
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Hellwalker
        # Remove Specialization for Hellwalker
        on player right clicks SpecializationGUI_Hellwalker in SpecializationGUI:
        - define job Hellwalker
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Hellwalker
        # Add Specialization for Miner
        on player left clicks SpecializationGUI_Miner in SpecializationGUI:
        - define job Miner
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Miner
        # Remove Specialization for Miner
        on player right clicks SpecializationGUI_Miner in SpecializationGUI:
        - define job Miner
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Miner
        # Add Specialization for Voidborn
        on player left clicks SpecializationGUI_Voidborn in SpecializationGUI:
        - define job Voidborn
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Voidborn
        # Remove Specialization for Voidborn
        on player right clicks SpecializationGUI_Voidborn in SpecializationGUI:
        - define job Voidborn
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Voidborn
        # Add Specialization for Wizard
        on player left clicks SpecializationGUI_Wizard in SpecializationGUI:
        - define job Wizard
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Wizard
        # Remove Specialization for Wizard
        on player right clicks SpecializationGUI_Wizard in SpecializationGUI:
        - define job Wizard
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Wizard
        # Add Specialization for Woodcutter
        on player left clicks SpecializationGUI_Woodcutter in SpecializationGUI:
        - define job Woodcutter
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Woodcutter
        # Remove Specialization for Woodcutter
        on player right clicks SpecializationGUI_Woodcutter in SpecializationGUI:
        - define job Woodcutter
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:SpecializationGUI_Woodcutter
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

SpecializationChecker:
    type: procedure
    definitions: input
    script:
    - choose <[input]>:
        - case Adventurer:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Aquanaut:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Blacksmith:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Builder:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Chef:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Digger:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Farmer:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Hellwalker:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Miner:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Voidborn:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Wizard:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Woodcutter:
            - determine <player.flag[Specializations].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

SpecializationGUI_Farmer:
    type: item
    debug: false
    material: fishing_rod
    display name: <&a>Farmer
    lore:
    - <empty>
    - <proc[SpecializationChecker].context[Farmer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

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
    - <&e>Right Click to UnSpecialize

SpecializationGUI_Info:
    type: item
    debug: false
    material: paper
    display name: <&e>Specialization Information
    lore:
    - <empty>
    - <&b>Levels 1-25<&co> <&e>2<&pc> Boost
    - <&b>Levels 25-50<&co> <&e>3<&pc> Boost
    - <&b>Levels 50-75<&co> <&e>4<&pc> Boost
    - <&b>Levels 75+<&co> <&e>5<&pc> Boost

SpecializationGUI_Empty:
    type: item
    debug: false
    material: black_stained_glass_pane