Archaeologist_DiggingAura_Item:
    type: item
    debug: false
    material: potion
    display name: <&color[#b56e28]>Digging Aura
    mechanisms:
      color: <&color[#b56e28]>
    recipes:
        1:
            type: shaped
            input:
            - air|dirt[quantity=64]|air
            - mud[quantity=64]|golden_shovel|gravel[quantity=64]
            - air|sand[quantity=64]|air

Archaeologist_DiggingAura_Handler:
    type: world
    debug: false
    events:
        on player consumes Archaeologist_DiggingAura_Item:
        - if <player.has_flag[digaura.active]>:
            - narrate "<&color[#b56e28]>Archaeologist <&7>» <&c>Your digging aura is already active!"
            - determine cancelled
        - cast fast_digging amplifier:1 duration:30s
        - flag <player> digaura.lessdura expire:30s
        - flag <player> digaura.active expire:30s
        - narrate "<&color[#b56e28]>Archaeologist <&7>» <&color[#87CEEB]>Your digging aura has been activated for the next 30 seconds!"
        - narrate "<&7>» <&6>Mining Speed Increased"
        - narrate "<&7>» <&3>Durability Usage Decreased"
        - playeffect effect:fireworks_spark <player.location.up>
        on player item takes damage flagged:digaura.lessdura priority:-1:
        - if <util.random.int[1].to[2]> == 1:
            - determine cancelled
        after player crafts Archaeologist_DiggingAura_Item:
        - inventory clear destination:<context.inventory>