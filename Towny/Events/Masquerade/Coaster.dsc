Coaster_Handler:
    type: world
    debug: false
    events:
        after block dispenses item location_flagged:Masquerade.luckrefill:
        - if <context.location> == <server.flag[Masquerade.luckrefill].if_null[<location>]>:
            - give <item[lingering_potion].with_single[potion_effects=[type=luck;amplifier=0]]> to:<server.flag[Masquerade.luckrefill].inventory>
        on delta time minutely every:1:
        - if <server.flag[Masquerade.invisrefill].location.chunk.is_loaded>:
            - cast invisibility <server.flag[Masquerade.invisrefill]> duration:infinite
        after redstone recalculated location_flagged:Masquerade.nbredstone:
        - modifyblock <context.location> air
        - wait 32s
        - modifyblock <context.location> <server.flag[Masquerade.redstone]>
        on player exits vehicle:
        - if <context.vehicle.has_flag[Masquerade]> && <player.has_flag[noleave]>:
            - determine cancelled
        on player enters vehicle:
        - if <context.vehicle.has_flag[Masquerade]>:
            - flag <player> noleave

Coaster_Item:
    type: item
    material: minecart
    flags:
      Masquerade: true