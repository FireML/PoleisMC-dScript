KitPreview_GUI:
    type: inventory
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