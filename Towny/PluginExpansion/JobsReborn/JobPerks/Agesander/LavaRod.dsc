Agesander_LavaRod_Item:
    type: item
    debug: false
    material: stone_shovel
    display name: <&gradient[from=#fc0313;to=#f5424e]>Lava Rod
    lore:
    - <empty>
    - <&8>» <&color[#fc0313]>Places lava when
    - <&8>» <&color[#fc0313]>you right click a block
    - <empty>
    - <&8>» <&color[#f5424e]> Has 20 uses
    - <empty>
    flags:
      Uses: 0
      MaxUses: 20
      Permission: poleis.jobperk.agesander.0
    recipes:
        1:
            type: shaped
            input:
            - lava_bucket|blaze_rod|lava_bucket
            - glowstone|blaze_rod|glowstone
            - lava_bucket|blaze_rod|lava_bucket

Agesander_LavaRod_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:LavaRod_Item using:hand:
        - ratelimit <player> 5t
        - determine passively cancelled
        - modifyblock <context.location> lava
        - inventory flag slot:hand uses:++
        - if <player.item_in_hand.flag[uses]> == <player.item_in_hand.flag[maxuses]>:
            - take iteminhand
        on player breaks block with:LavaRod_Item:
        - determine cancelled