KitPreview_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&8>Kit Preview
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []

KitPreview_GUI_Handler:
    type: world
    debug: false
    events:
        on player clicks item in KitPreview_GUI:
        - determine cancelled
        on player left clicks block with:*Kit:
        - define contents <context.item.flag[contents].if_null[<list>]>
        - foreach <[contents].filter[starts_with[command<&co>]]> as:c:
            - define contents:<-:<[c]>
            - define contents:->:<item[KitPreview_GUI_CommandMarker]>
        - define inv <inventory[KitPreview_GUI]>
        - inventory set destination:<[inv]> origin:<[contents]>
        - inventory open destination:<[inv]>

KitPreview_GUI_CommandMarker:
    type: item
    debug: false
    material: paper
    display name: <&b>Command
    lore:
    - <empty>
    - <&c>Commands cannot be previewed.
    flags:
      id: <util.random.duuid>