WeepingVinesBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Weeping Vines Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7ImlkIjoiODFjZjdlZDgyZTJlNGJkNzg4MzI0ZWE5MDcwNzgzZDciLCJ0eXBlIjoiU0tJTiIsInVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzc3MzQxZmI4ODM5OTMxYjBmOTk2MzgwNzRmYTc2ZTEwZjFhMzhhYzZiYmY5M2Q4Yzc1MjJiYjNkYWYyYThlYSIsInByb2ZpbGVJZCI6IjgwMThhYjAwYjJhZTQ0Y2FhYzliZjYwZWY5MGY0NWU1IiwidGV4dHVyZUlkIjoiNzc3MzQxZmI4ODM5OTMxYjBmOTk2MzgwNzRmYTc2ZTEwZjFhMzhhYzZiYmY5M2Q4Yzc1MjJiYjNkYWYyYThlYSJ9fSwic2tpbiI6eyJpZCI6IjgxY2Y3ZWQ4MmUyZTRiZDc4ODMyNGVhOTA3MDc4M2Q3IiwidHlwZSI6IlNLSU4iLCJ1cmwiOiJodHRwOi8vdGV4dHVyZXMubWluZWNyYWZ0Lm5ldC90ZXh0dXJlLzc3NzM0MWZiODgzOTkzMWIwZjk5NjM4MDc0ZmE3NmUxMGYxYTM4YWM2YmJmOTNkOGM3NTIyYmIzZGFmMmE4ZWEiLCJwcm9maWxlSWQiOiI4MDE4YWIwMGIyYWU0NGNhYWM5YmY2MGVmOTBmNDVlNSIsInRleHR1cmVJZCI6Ijc3NzM0MWZiODgzOTkzMWIwZjk5NjM4MDc0ZmE3NmUxMGYxYTM4YWM2YmJmOTNkOGM3NTIyYmIzZGFmMmE4ZWEifSwiY2FwZSI6bnVsbH0=
    recipes:
        1:
            type: shaped
            input:
            - Weeping_Vines|Weeping_Vines|Weeping_Vines
            - Weeping_Vines|Weeping_Vines|Weeping_Vines
            - Weeping_Vines|Weeping_Vines|Weeping_Vines

WeepingVinesBundle_Uncraft:
    type: item
    debug: false
    material: Weeping_Vines
    no_id: true
    recipes:
        1:
            type: shapeless
            input: WeepingVinesBundle_Item
            output_quantity: 9
