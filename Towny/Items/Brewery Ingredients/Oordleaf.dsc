Oordleaf_Item:
    type: item
    debug: false
    material: lily_pad
    display name: <&2>O<&a>ordleaf
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A large leaf of a tree which
    - <&7>is eaten as celebration by
    - <&7>grateful villagers
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
Oordleaf_Handler:
    type: world
    debug: false
    events:
        on player right clicks villager flagged:!noOordleaf chance:50:
        - if <player.has_effect[hero_of_the_village]> && <context.entity.profession> != NONE && <context.entity.profession> != NITWIT:
            - flag <player> noOordleaf expire:5m
            - drop Oordleaf_Item <context.entity.location>
