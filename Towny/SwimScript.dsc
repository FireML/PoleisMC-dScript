SwimScript:
    type: world
    events:
        on player steps on water flagged:SwimScript:
        - stop if:<player.swimming.not>
        - if <player.flag[SwimScript]> == 20:
            - narrate "<&b>You did it. Well done."
            - random:
                - repeat 1:
                    - give to:<player.inventory> apple
                    - narrate "<&6>1x Apple <&b>was added to your inventory"
                - repeat 1:
                    - give to:<player.inventory> dirt
                    - narrate "<&6>1x Dirt <&b>was added to your inventory"
            - flag <player> SwimScript:!
        - else:
            - flag <player> SwimScript:+:1
        on player right clicks block with:SwimScriptPaper:
        - stop if:<player.has_flag[SwimScript]>
        - take iteminhand
        - flag <player> SwimScript
        - narrate <&b>Started

SwimScriptPaper:
    type: item
    material: paper
    display name: <&b>Swim Script Paper
