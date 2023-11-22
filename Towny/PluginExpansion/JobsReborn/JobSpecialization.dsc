# Job Specializations
# Written by FireML (13/10/2022)
# Penguin helped with the GUI! (11/01/2023)

Specialization_Command:
    type: command
    debug: false
    name: specialization
    description: Allows you to choose a Job Specialization.
    usage: /specialization [add/remove] [job]
    tab completions:
      1: add|remove
      2: <context.args.get[1].equals[add].if_true[<jobs.parse[name].exclude[<player.flag[Specializations].if_null[<empty>]>]>].if_false[<context.args.get[1].equals[remove].if_true[<player.flag[Specializations].if_null[<empty>]>].if_false[<empty>]>]>
    script:
    # Check if nothing was specified
    - if <context.args.size> == 0:
        - inventory open d:Specialization_GUI
        - stop
    # Check if arg 1 is empty
    - if <context.args.get[1].if_null[null]> == null:
        - inventory open d:Specialization_GUI
        - stop
    # Define the job so we don't need to repeat the tag
    - define job <context.args.get[2].if_null[null]>
    # If job wasn't specified, ask player to specify
    - if <[job]> == null:
        - narrate "<proc[servername]> <&c>Please specify a job"
        - stop
    # If server doesn't have the specified job, tell the player
    - if <jobs.parse[name].contains[<[job]>].not>:
        - narrate "<proc[servername]> <&c>This job doesn't exist"
        - stop
    # Get arg 1
    - choose <context.args.first>:
        # If it is "add", run this
        - case add:
            - inject specializationadd_task
        # If it is "remove", run this
        - case remove:
            - inject specializationremove_task

Specialization_GUI:
    type: inventory
    debug: false
    inventory: chest
    title: <&1>Job Specializations
    gui: true
    slots:
    - [Specialization_GUI_Info] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty]
    - [Specialization_GUI_Empty] [Specialization_GUI_Agesander] [Specialization_GUI_Archaeologist] [Specialization_GUI_Architect] [Specialization_GUI_Aristos] [Specialization_GUI_Blacksmith] [Specialization_GUI_Chef] [Specialization_GUI_Chemist] [Specialization_GUI_Empty]
    - [Specialization_GUI_Empty] [Specialization_GUI_Explorer] [Specialization_GUI_Farmer] [Specialization_GUI_Miner] [Specialization_GUI_Seafarer] [Specialization_GUI_Tekton] [Specialization_GUI_VoidKhaos] [Specialization_GUI_Empty] [Specialization_GUI_Empty]
    - [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty]
    - [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Exit] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty] [Specialization_GUI_Empty]

SpecializationAdd_Task:
    type: task
    debug: false
    script:
    - if <player.flag[Specializations].if_null[<list>].size> == 3:
        - narrate "<proc[servername]> <&c>You have reached the maximum Specializations (3)"
        - inventory close
        - stop
    # Check if the player is already specialized in this job
    - if <player.flag[Specializations].if_null[<list>].contains[<[job]>]>:
        - narrate "<proc[servername]> <&c>You are already specialized in this job"
        - inventory close
        - stop
    # Add the job to the player's specializations
    - flag <player> Specializations:->:<[job]>
    - inject specialization_permissiongiver
    - narrate "<proc[servername]> <&color[#87CEEB]>You are now specialized in <&6><[job]>"

SpecializationRemove_Task:
    type: task
    debug: false
    script:
    # Check if the player has the specialization, if they don't, tell them
    - if <player.flag[Specializations].if_null[<list>].contains[<[job]>].not>:
        - narrate "<proc[servername]> <&c>You are not specialized in this job"
        - inventory close
        - stop
    # Remove the job from the player's specializations
    - inject specialization_permissionremover
    - flag <player> Specializations:<-:<[job]>
    - narrate "<proc[servername]> <&color[#87CEEB]>You are no longer specialized in <&6><[job]>"

JobSpecialization_Handler:
    type: world
    debug: false
    events:
        ## Remove Specialization on Job Quit
        after jobs player leaves job:
        - if <player.flag[Specializations].if_null[<list>].contains[<context.job.name>]>:
            - inject specialization_permissionremover
            - flag <player> Specializations:<-:<context.job.name>
            - narrate "<proc[servername]> <&color[#87CEEB]>You are no longer specialized in <&6><context.job.name>"
        ## Add Specialization for Job
        on player left clicks item in Specialization_GUI:
        - ratelimit <player> 5t
        - stop if:<context.item.has_flag[Job].not>
        - if <player.current_jobs.parse[name].contains[<context.item.flag[Job]>].not>:
            - narrate "<proc[servername]> <&c>You must be in this job to specialize"
            - stop
        - define job <context.item.flag[Job]>
        - inject SpecializationAdd_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:Specialization_GUI_<[Job]>
        ## Remove Specialization for Job
        on player right clicks item in Specialization_GUI:
        - ratelimit <player> 5t
        - stop if:<context.item.has_flag[Job].not>
        - if <player.current_jobs.parse[name].contains[<context.item.flag[Job]>].not>:
            - narrate "<proc[servername]> <&c>You must be in this job to specialize"
            - stop
        - define job <context.item.flag[Job]>
        - inject SpecializationRemove_Task
        - inventory set slot:<context.slot> destination:<player.open_inventory> origin:Specialization_GUI_<[Job]>
        on jobs player levels up job:
        - define job <context.job.name>
        - inject specialization_permissiongiver

Specialization_PermissionGiver:
    type: task
    debug: false
    script:
    - stop if:<player.exists.not>
    - stop if:<[job].exists.not>
    - stop if:<jobs.parse[name].contains[<[job]>].not>
    - if <player.flag[specializations].if_null[<list>].contains[<[job]>]>:
        - if <player.job[<[job]>].level.if_null[1]> < 25:
            - inject specialization_permissionremover
            - permission add jobs.boost.<[job]>.all.0.02
        - else if <player.job[<[job]>].level.if_null[1]> < 50:
            - inject specialization_permissionremover
            - permission add jobs.boost.<[job]>.all.0.03
        - else if <player.job[<[job]>].level.if_null[1]> < 75:
            - inject specialization_permissionremover
            - permission add jobs.boost.<[job]>.all.0.04
        - else if <player.job[<[job]>].level.if_null[1]> >= 75:
            - inject specialization_permissionremover
            - permission add jobs.boost.<[job]>.all.0.05

Specialization_PermissionRemover:
    type: task
    debug: false
    script:
    - stop if:<player.exists.not>
    - stop if:<[job].exists.not>
    - permission remove jobs.boost.<[job]>.all.0.02
    - permission remove jobs.boost.<[job]>.all.0.03
    - permission remove jobs.boost.<[job]>.all.0.04
    - permission remove jobs.boost.<[job]>.all.0.05

SpecializationChecker_Proc:
    type: procedure
    debug: false
    definitions: input
    script:
    - choose <[input]>:
        - case Explorer:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Seafarer:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Blacksmith:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Architect:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Chef:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Archaeologist:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Farmer:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Agesander:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Miner:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case VoidKhaos:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Chemist:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Tekton:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>
        - case Aristos:
            - determine <player.flag[Specializations].if_null[<list>].contains[<[input]>].if_true[<&a>Specialized].if_false[<&c>Not Specialized]>

# GUI detail
Specialization_GUI_Agesander:
    type: item
    debug: false
    material: Glowstone
    display name: <&color[#f0551a]>Agesander
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Agesander]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Agesander

Specialization_GUI_Archaeologist:
    type: item
    debug: false
    material: diamond_shovel
    display name: <&color[#b56e28]>Archaeologist
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Archaeologist]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Archaeologist

Specialization_GUI_Aristos:
    type: item
    debug: false
    material: Beehive
    display name: <&color[#eba937]>Aristos
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Aristos]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Aristos

Specialization_GUI_Blacksmith:
    type: item
    debug: false
    material: Furnace
    display name: <&color[#c4a602]>Blacksmith
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Blacksmith]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Blacksmith

Specialization_GUI_Architect:
    type: item
    debug: false
    material: brick_stairs
    display name: <&color[#9c17a6]>Architect
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Architect]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Architect

Specialization_GUI_Chef:
    type: item
    debug: false
    material: cooked_beef
    display name: <&color[#b09f71]>Chef
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Chef]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Chef

Specialization_GUI_Chemist:
    type: item
    debug: false
    material: Brewing_Stand
    display name: <&color[#de5273]>Chemist
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Chemist]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Chemist

Specialization_GUI_Explorer:
    type: item
    debug: false
    material: leather_boots
    display name: <&color[#1e8005]>Explorer
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Explorer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Explorer

Specialization_GUI_Farmer:
    type: item
    debug: false
    material: Composter
    display name: <&color[#07ab80]>Farmer
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Farmer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Farmer

Specialization_GUI_Miner:
    type: item
    debug: false
    material: diamond_pickaxe
    display name: <&color[#858177]>Miner
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Miner]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Miner

Specialization_GUI_Seafarer:
    type: item
    debug: false
    material: fishing_rod
    display name: <&color[#0cfafa]>Seafarer
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Seafarer]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    mechanisms:
        hides: enchants
    enchantments:
        - unbreaking:50
    flags:
      Job: Seafarer

Specialization_GUI_Tekton:
    type: item
    debug: false
    material: birch_log
    display name: <&color[#69522c]>Tekton
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[Tekton]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    flags:
      Job: Tekton

Specialization_GUI_VoidKhaos:
    type: item
    debug: false
    material: Dragon_Breath
    display name: <&color[#72017a]>VoidKhaos
    lore:
    - <empty>
    - <proc[SpecializationChecker_Proc].context[VoidKhaos]>
    - <empty>
    - <&e>Left Click to Specialize
    - <&e>Right Click to Unspecialize
    mechanisms:
        hides: enchants
    enchantments:
        - unbreaking:50
    flags:
      Job: VoidKhaos

Specialization_GUI_Exit:
    type: item
    debug: false
    material: structure_void
    display name: <&color[#77dd77]>Exit
    flags:
      playercommand: cp jobs

Specialization_GUI_Info:
    type: item
    debug: false
    material: book
    display name: <&e>Specialization Information
    lore:
    - <empty>
    - <&color[#87CEEB]>When chosen, Job Specializations
    - <&color[#87CEEB]>boost both Income and EXP for a job.
    - <empty>
    - <&color[#87CEEB]>╾⊰ Job Levels 1-25<&co> <&e>2<&pc>
    - <&color[#87CEEB]>╾⊰ Job Levels 25-50<&co> <&e>3<&pc>
    - <&color[#87CEEB]>╾⊰ Job Levels 50-75<&co> <&e>4<&pc>
    - <&color[#87CEEB]>╾⊰ Job Levels 75+<&co> <&e>5<&pc>

Specialization_GUI_Empty:
    type: item
    debug: false
    material: blue_stained_glass_pane
