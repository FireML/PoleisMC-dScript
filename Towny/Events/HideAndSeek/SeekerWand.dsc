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
        createdBy: <player.if_null[null]>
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