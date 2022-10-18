HnS_Seeker_Wand:
    type: item
    debug: false
    material: wooden_sword
    display name: <&6><&l>Seeker's Stick
    lore:
    - <&f>Given to the seekers during
    - <&f>a round of hide and seek
    - <&8><&o>[Hide and Seek]
    mechanisms:
        unbreakable: true
        custom_model_data: 1
        attribute_modifiers:
            GENERIC_ATTACK_DAMAGE:
                1:
                    operation: MULTIPLY_SCALAR_1
                    amount: 0
                    slot: HAND
                    id: CB3F55D3-645C-4F38-A497-9C13A33DB5CF
    flags:
        gameId: <server.flag[HideAndSeek.GameID].if_null[0]>
        createdBy: <player>
        createdTimestamp: <util.current_time_millis>

HnS_Seeker_World:
    type: world
    debug: false
    events:
        on player damages player with:HnS_Seeker_Wand bukkit_priority:LOWEST:
        - determine passively cancelled
        - stop if:<context.damager.item_in_hand.flag[gameId].equals[<server.flag[HideAndSeek.GameID].if_null[-1]>].not>
        - stop if:<context.entity.location.world.name.to_lowercase.equals[events].not>
        - playeffect at:<context.entity.location.up[2]> effect:REDSTONE quantity:20 offset:1 special_data:1.2|purple
        - playsound <context.entity.location> sound:entity_enderman_teleport
        - narrate "<context.damager.name> has caught <context.entity.name>!" targets:<context.damager.world.players>
        - wait 1t
        - teleport <context.entity> <server.flag[HideAndSeek.CatchLoc]>

HnS_Setup_Command:
    type: command
    debug: false
    name: hideandseek
    description: Manage the status of the hide and seek items
    usage: /hideandseek <&lt>arg<&gt>
    permission: poleis.event.hideandseek
    tab completions:
        1: reset|setlocation|getstick|help
    script:
    - choose <context.args.get[1].if_null[help].to_lowercase>:
        - case reset:
            - flag server HideAndSeek.GameID:++
            - narrate "<&e><&l>[HNS] <&f>Game ID updated. All existing seeker sticks invalidated."
        - case setlocation:
            - flag server HideAndSeek.CatchLoc:<player.location>
            - narrate "<&e><&l>[HNS] <&f>Caught players will now be teleported to <player.location.simple.formatted>"
        - case getstick:
            - give HnS_Seeker_Wand
            - narrate "<&e><&l>[HNS] <&f>You have been given a seeker stick"
        - case help:
            - narrate "<&e><&l>*********** Hide and Seek ***********"
            - narrate " <&e>help <&f>- show this help message"
            - narrate " <&e>reset <&f>- updates the hide and seek session and invalidates"
            - narrate "         any existing seeker sticks"
            - narrate " <&e>setlocation <&f>- set the new location for found players to"
            - narrate "         be teleported as your current location"
            - narrate " <&e>getstick <&f>- get a seeker stick valid for the current"
            - narrate "         running round of hide and seek"
        - default:
            - narrate "<&e><&l>*********** Hide and Seek ***********"
            - narrate " <&e>help <&f>- show this help message"
            - narrate " <&e>reset <&f>- updates the hide and seek session and invalidates"
            - narrate "         any existing seeker sticks"
            - narrate " <&e>setlocation <&f>- set the new location for found players to"
            - narrate "         be teleported as your current location"
            - narrate " <&e>getstick <&f>- get a seeker stick valid for the current"
            - narrate "         running round of hide and seek"

