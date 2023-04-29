SecretTrade:
    type: world
    debug: false
    events:
        on villager acquires trade:
        - stop if:<context.entity.has_flag[noSecretTrade]>
        - flag <context.entity> noSecretTrade
        - stop if:<context.entity.has_flag[replacedTrade]>
        - if <util.random_chance[0.001]>:
            - flag <context.entity> replacedTrade:<context.trade>
            - determine trade[max_uses=1;inputs=<context.trade.inputs>;result=SecretTitle_Voucher_Item]
        after player trades with merchant result:SecretTitle_Voucher_Item:
        - adjust <context.merchant> trades:<context.merchant.trades.replace[<context.trade>].with[<context.merchant.flag[replacedTrade]>]>
        - flag <context.merchant> replacedtrade:!
        on player right clicks block with:SecretTitle_Voucher_Item:
        - determine passively cancelled
        - if <player.has_permission[poleis.title.trader]>:
            - narrate "<&c>You already have this title!"
            - stop
        - take <context.item>
        - permission add poleis.title.trader
        - narrate "<&a>Redeemed the <&gradient[from=#55FF55;to=#00AA00]>Trader <&a>Title!"

SecretTitle_Voucher_Item:
    type: item
    debug: false
    material: paper
    display name: <&gradient[from=#55FF55;to=#00AA00]>Trader <&f>Title
    lore:
    - <empty>
    - <&b>Allows you to redeem a rare Trader Title.