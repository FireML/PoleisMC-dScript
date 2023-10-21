BrewRecipe_Command:
    type: command
    debug: false
    name: brewrecipe
    description: Shows a brewing recipe
    usage: /brewrecipe [recipe]
    tab completions:
      1: <script.data_key[data.brews].if_null[<list>].alphabetical>
    aliases:
    - brewingrecipe
    - brecipe
    data:
        brews:
        - Ambrosia
        - BuccaneerBroth
        - CrystallineCordial
        - DennerResin
        - DwarvenDraught
        - EnchantedMist
        - Gravity
        - HellfireSpirits
        - IcebloodSoup
        - Lemas
        - Levity
        - LiquidLuck
        - PepperupPotion
        - RainbowCocktail
        - RillEssence
        - SailorSolace
        - TemporalTincture
        - TickTonick
        - TitansGoblet
        - Velocity
    script:
    - define brew <context.args.first.if_null[null]>
    - if <script.data_key[data.brews].if_null[<list>].contains[<[brew]>]>:
        - adjust <player> show_book:<[brew]>_BrewBook
    - else:
        - narrate "/<context.alias> [recipe]" format:usage_format