MMORedeem_Data:
    type: data
    prefix: <&b><&l>Redeem <&7><&chr[2799]>

MMOCredits_Command:
    type: command
    debug: true
    name: mmocredits
    description: A command to handle a player's McMMO Credits
    usage: /mmocredits
    tab completions:
      1: give|take|set
      2: <server.online_players.filter[has_flag[vanished].not].parse[name]>
      3: <&lb>amount<&rb>
    permission: poleis.admin.mmocredits
    script:
    # Show player their balance if no args are present
    - if <context.args.size> == 0:
        - narrate "<&c>Please specify an arg. (give/take/set)"
        - stop
    # Match the player. Error if player doesn't exist
    - define target <server.match_offline_player[<context.args.get[2]>].if_null[null]>
    - if <[target]> == null:
        - narrate "<&c>The player you have specified doesn't exist"
        - stop
    # Check if the amount is valid
    - define amount <context.args.get[3].if_null[null]>
    - if <[amount]> == null:
        - narrate "<&c>Please specify an amount"
        - stop
    - if <[amount].is_integer.not>:
        - narrate "<&c>Amount must be an integer"
        - stop
    - if <[amount]> < 1:
        - narrate "<&c>Amount must be over 1"
        - stop
    # Check the args
    - choose <context.args.first>:
        # If arg 1 = give, run this
        - case give:
            - flag <[target]> MMOCreditsTotal:+:<[amount]>
            - narrate "<&6><[target].name> <&b>new credits: <&6><[target].flag[MMOCreditsTotal].if_null[0]>"
        # If arg 1 = take, run this
        - case take:
            - flag <[target]> MMOCreditsTotal:-:<[amount]>
            - narrate "<&6><[target].name> <&b>new credits: <&6><[target].flag[MMOCreditsTotal].if_null[0]>"
        # If arg 1 = set, run this
        - case set:
            - flag <[target]> MMOCreditsTotal:<[amount]>
            - narrate "<&6><[target].name> <&b>new credits: <&6><[target].flag[MMOCreditsTotal].if_null[0]>"

MMORedeem_Command:
    type: command
    name: MMORedeem
    description: Lets you handle your McMMO Credits
    usage: /MMORedeem
    permission: poleis.user.mmoredeem
    script:
    - inventory open d:MMORedeem_GUI

MMORedeem_GUI:
    type: inventory
    inventory: chest
    title: <&b><&l>MMORedeem
    gui: true
    slots:
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Acrobatics] [MMORedeem_GUI_Alchemy] [MMORedeem_GUI_Archery] [MMORedeem_GUI_Axes] [MMORedeem_GUI_Excavation] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Total] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Fishing] [MMORedeem_GUI_Herbalism] [MMORedeem_GUI_Mining] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Spent] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Repair] [MMORedeem_GUI_Swords] [MMORedeem_GUI_Taming] [MMORedeem_GUI_Unarmed] [MMORedeem_GUI_Woodcutting] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Information] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue]

MMORedeem_GUI_Handler:
    type: world
    events:
        on player chats flagged:RedeemSkill bukkit_priority:highest:
        - determine passively cancelled
        - if <context.message.is_integer.not>:
            - narrate "<script[MMORedeem_Data].parsed_key[Prefix]> <&c>Value was not an integer. Cancelling Assignment"
            - flag <player> RedeemSkill:!
            - stop
        - if <player.flag[MMOCreditsTotal]> < <context.message>:
            - narrate "<script[MMORedeem_Data].parsed_key[Prefix]> <&c>You don't have enough credits! Cancelling Assignment"
            - flag <player> RedeemSkill:!
            - stop
        - repeat <context.message>:
            - flag <player> XPAdd:+:1500
        - flag <player> MMOCreditsSpent:+:<context.message>
        - mcmmo add xp skill:<player.flag[RedeemSkill]> quantity:<player.flag[XPAdd]>
        - narrate "<script[MMORedeem_Data].parsed_key[Prefix]> <&a>You successfully applied <&b><context.message> <&a>credits to the <&b><player.flag[RedeemSkill]> <&a>Skill!"
        - flag <player> XPAdd:!
        - flag <player> RedeemSkill:!
        on player clicks item in MMORedeem_GUI:
        - determine passively cancelled
        - stop if:<context.item.has_flag[skill].not>
        - if <player.flag[MMOCreditsTotal]> == 0:
            - inventory close
            - narrate "<script[MMORedeem_Data].parsed_key[Prefix]> <&c>You don't have any credits"
            - stop
        - else:
            - flag <player> RedeemSkill:<context.item.flag[skill]>
            - inventory close
            - narrate "<script[MMORedeem_Data].parsed_key[Prefix]> <&a>Please specify the amount of credits you would like to add. Write 0 in chat to cancel! <&7>(<&b>Credits<&co> <&a><player.flag[MMOCreditsTotal]><&7>)"

MMORedeem_GUI_Black:
    type: item
    material: black_stained_glass_pane
    mechanisms:
        hides:
        - all

MMORedeem_GUI_Blue:
    type: item
    material: blue_stained_glass_pane
    mechanisms:
        hides:
        - all

MMORedeem_GUI_Total:
    type: item
    material: nether_star
    mechanisms:
        hides:
        - all
    display name: <&e><&l>McMMO Credits
    lore:
    - <&b><&chr[2799]> <&a><player.flag[MMOCreditsTotal].if_null[0]>

MMORedeem_GUI_Spent:
    type: item
    material: emerald
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Credits Spent
    lore:
    - <&b><&chr[2799]> <&a><player.flag[MMOCreditsSpent].if_null[0]>

MMORedeem_GUI_Information:
    type: item
    material: paper
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Information
    lore:
    - <&b>Each credit adds a certain
    - <&b>amount of exp to your total

MMORedeem_GUI_Acrobatics:
    type: item
    material: leather_boots
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Acrobatics
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Acrobatics]>
    flags:
      skill: Acrobatics

MMORedeem_GUI_Alchemy:
    type: item
    material: potion
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Alchemy
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Alchemy]>
    flags:
      skill: Alchemy

MMORedeem_GUI_Archery:
    type: item
    material: bow
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Archery
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Archery]>
    flags:
      skill: Archery

MMORedeem_GUI_Axes:
    type: item
    material: diamond_axe
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Axes
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Axes]>
    flags:
      skill: Axes

MMORedeem_GUI_Excavation:
    type: item
    material: diamond_shovel
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Excavation
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Excavation]>
    flags:
      skill: Excavation

MMORedeem_GUI_Fishing:
    type: item
    material: fishing_rod
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Fishing
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Fishing]>
    flags:
      skill: Fishing

MMORedeem_GUI_Herbalism:
    type: item
    material: farmland
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Herbalism
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Herbalism]>
    flags:
      skill: Herbalism

MMORedeem_GUI_Mining:
    type: item
    material: diamond_pickaxe
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Mining
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Mining]>
    flags:
      skill: Mining

MMORedeem_GUI_Repair:
    type: item
    material: anvil
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Repair
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Repair]>
    flags:
      skill: Repair

MMORedeem_GUI_Swords:
    type: item
    material: diamond_sword
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Swords
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Swords]>
    flags:
      skill: Swords

MMORedeem_GUI_Taming:
    type: item
    material: bone
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Taming
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Taming]>
    flags:
      skill: Taming

MMORedeem_GUI_Unarmed:
    type: item
    material: stick
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Unarmed
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Unarmed]>
    flags:
      skill: Unarmed

MMORedeem_GUI_Woodcutting:
    type: item
    material: oak_log
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Woodcutting
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Woodcutting]>
    flags:
      skill: Woodcutting