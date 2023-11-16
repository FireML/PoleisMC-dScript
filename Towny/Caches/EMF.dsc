EMF_Cache:
    type: item
    debug: false
    material: barrel
    display name: <&e>EMF Cache
    flags:
      PreventPlace: true
    lore:
    - <empty>
    - <&a>Right Click to Open

EMF_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:EMF_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[EMF_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server <[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

EMF_Cache_Items:
    type: data
    debug: false
    items:
    - heart_of_the_sea
    - nautilus_shell[quantity=4]
    - tropical_fish[quantity=8]
    - pufferfish[quantity=8]
    - command:"cc give physical Uncommon_Crate 1 [player]"
