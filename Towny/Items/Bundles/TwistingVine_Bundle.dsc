TwistingVinesBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Twisting Vines Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7ImlkIjoiOWEwYmMyMDM0M2MwNDNlY2IyOGEzZWRhYmNkZDllM2YiLCJ0eXBlIjoiU0tJTiIsInVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWNmYWQxZTg1ZDUwMzVhNmE3YWJmOTg1ZmM0NGQ5NWZhZDljMzNiYjk5MDMyOTYyZmZkNGE1MmQ5YWU0MjdkNyIsInByb2ZpbGVJZCI6IjgwMThhYjAwYjJhZTQ0Y2FhYzliZjYwZWY5MGY0NWU1IiwidGV4dHVyZUlkIjoiZWNmYWQxZTg1ZDUwMzVhNmE3YWJmOTg1ZmM0NGQ5NWZhZDljMzNiYjk5MDMyOTYyZmZkNGE1MmQ5YWU0MjdkNyJ9fSwic2tpbiI6eyJpZCI6IjlhMGJjMjAzNDNjMDQzZWNiMjhhM2VkYWJjZGQ5ZTNmIiwidHlwZSI6IlNLSU4iLCJ1cmwiOiJodHRwOi8vdGV4dHVyZXMubWluZWNyYWZ0Lm5ldC90ZXh0dXJlL2VjZmFkMWU4NWQ1MDM1YTZhN2FiZjk4NWZjNDRkOTVmYWQ5YzMzYmI5OTAzMjk2MmZmZDRhNTJkOWFlNDI3ZDciLCJwcm9maWxlSWQiOiI4MDE4YWIwMGIyYWU0NGNhYWM5YmY2MGVmOTBmNDVlNSIsInRleHR1cmVJZCI6ImVjZmFkMWU4NWQ1MDM1YTZhN2FiZjk4NWZjNDRkOTVmYWQ5YzMzYmI5OTAzMjk2MmZmZDRhNTJkOWFlNDI3ZDcifSwiY2FwZSI6bnVsbH0=
    recipes:
        1:
            type: shaped
            input:
            - Twisting_Vines|Twisting_Vines|Twisting_Vines
            - Twisting_Vines|Twisting_Vines|Twisting_Vines
            - Twisting_Vines|Twisting_Vines|Twisting_Vines

TwistingVinesBundle_Uncraft:
    type: item
    debug: false
    material: Twisting_Vines
    no_id: true
    recipes:
        1:
            type: shapeless
            input: TwistingVinesBundle_Item
            output_quantity: 9
