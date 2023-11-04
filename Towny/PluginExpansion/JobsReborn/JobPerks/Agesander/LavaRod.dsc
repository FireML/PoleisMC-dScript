Agesander_LavaRod_Item:
    type: item
    debug: false
    material: blaze_rod
    display name: <&gradient[from=#fc0313;to=#f5424e]>Lava Rod
    lore:
    - <empty>
    - <&8>» <&color[#fc0313]>Places lava when
    - <&8>» <&color[#fc0313]>you right click a block
    - <empty>
    - <&8>» <&color[#f5424e]>Has 20 uses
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
        on player right clicks block with:Agesander_LavaRod_Item:
        - ratelimit <player> 5t
        - if <player.has_permission[poleis.jobperk.agesander.0].not>:
          - narrate "<proc[servername]> <&c>You must be <&color[#f0551a]>level 25 Agesander <&c>to use the Lava Rod!"
          - determine cancelled
        - if <player.has_permission[poleis.jobperk.agesander.0]>:
          - determine passively cancelled
          - modifyblock <context.location> lava
          - inventory flag slot:hand uses:++
        - if <player.item_in_hand.flag[uses]> == <player.item_in_hand.flag[maxuses]>:
            - narrate "<proc[servername]> <&c>Your <&color[#f0551a]>Lava Rod <&c>ran out of uses and was taken!"
            - take iteminhand
        on player breaks block with:Agesander_LavaRod_Item:
        - determine cancelled
