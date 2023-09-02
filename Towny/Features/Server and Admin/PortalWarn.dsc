PortalWarn_Handler:
    type: world
    debug: false
    events:
        on player clicks end_portal_frame with:ender_eye using:hand:
        - narrate "<proc[servername]> <&c>End Portals will not work. We have stopped you from wasting an ender eye."
        - determine cancelled
        on player clicks end_portal_frame with:ender_eye using:off_hand:
        - narrate "<proc[servername]> <&c>End Portals will not work. We have stopped you from wasting an ender eye."
        - determine cancelled