Head_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&e>Head Cache
    flags:
      PreventPlace: true
      PreventEquip: true
    lore:
    - <empty>
    - <&a>Right Click to Open

Head_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Head_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Head_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

Head_Cache_Items:
    type: data
    debug: false
    items:
    - wither_skeleton_skull
    - creeper_head
    - skeleton_skull
    - zombie_head
    - dragon_head
    - playerhead_item