Potion_Cache:
    type: item
    debug: false
    material: glass_bottle
    display name: <&e>Potion Cache
    flags:
      PreventUse: true
      PreventEquip: true
    lore:
    - <empty>
    - <&a>Right Click to Open

Potion_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Potion_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Potion_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

Potion_Cache_Items:
    type: data
    debug: false
    items:
    - potion[potion_effects=[type=speed;amplifier=0;duration=10m]]
    - potion[potion_effects=[type=speed;amplifier=1;duration=10m]]
    - potion[potion_effects=[type=strength;amplifier=0;duration=10m]]
    - potion[potion_effects=[type=strength;amplifier=1;duration=10m]]
    - potion[potion_effects=[type=regeneration;amplifier=0;duration=10m]]
    - potion[potion_effects=[type=regeneration;amplifier=1;duration=10m]]
    - potion[potion_effects=[type=damage_resistance;amplifier=0;duration=10m]]
    - potion[potion_effects=[type=damage_resistance;amplifier=1;duration=10m]]
    - potion[potion_effects=[type=fire_resistance;amplifier=0;duration=20m]]