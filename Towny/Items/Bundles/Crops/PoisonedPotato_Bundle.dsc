PoisonedPotatoBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Poisoned Potato Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzM0N2M5ZWNiNjVjOTJmZTQ3ZjhlMzgyMmRjMzM3OGU5OTc0ZmRhMGQwYzQ4OGNjNzNjZGU5ZTcwZDBkY2I3YSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - poisonous_potato|poisonous_potato|poisonous_potato
            - poisonous_potato|poisonous_potato|poisonous_potato
            - poisonous_potato|poisonous_potato|poisonous_potato

PoisonedPotatoBundle_Uncraft:
    type: item
    debug: false
    material: poisonous_potato
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PoisonedPotatoBundle_Item
            output_quantity: 9
