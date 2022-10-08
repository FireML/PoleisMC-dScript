DisableMendingTrade:
  type: world
  debug: false
  events:
    on villager acquires trade:
      - if <context.trade.result.advanced_matches[enchanted_book]> && <context.trade.result.enchantment_map.contains[mending]>:
        - determine trade[max_uses=1;inputs=emerald[quantity=<util.random.int[32].to[64]>];result=creeper_head]
    #on villager replenishes trade:
    #  - if <context.trade.result.advanced_matches[enchanted_book]> && <context.trade.result.enchantment_map.contains[mending]>:
    #    - determine 0
    #on player mends item:
    #- narrate <context.repair_amount> targets:<server.match_player[MiniMuleNZ]>
    #  - determine 1
