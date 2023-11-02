Trader_Title_Handler:
    type: world
    debug: false
    events:
        on villager acquires trade chance:0.01:
        - stop if:<context.entity.has_flag[noSecretTrade]>
        - flag <context.entity> noSecretTrade
        - stop if:<context.entity.has_flag[replacedTrade]>
        - flag <context.entity> replacedTrade:<context.trade>
        - determine trade[max_uses=1;inputs=<context.trade.inputs>;result=Trader_Title_Voucher_Item]
        after player trades with merchant result:Trader_Title_Voucher_Item:
        - adjust <context.merchant> trades:<context.merchant.trades.replace[<context.trade>].with[<context.merchant.flag[replacedTrade]>]>
        - flag <context.merchant> replacedtrade:!
        on player right clicks block with:Trader_Title_Voucher_Item using:hand:
        - determine passively cancelled
        - if <player.has_permission[poleis.title.trader]>:
            - narrate "<proc[servername]> <&c>You already have this title!"
            - stop
        - take iteminhand quantity:1
        - permission add poleis.title.trader
        - narrate "<proc[ServerName]> <&color[#87CEEB]>You have been awarded the <&gradient[from=#55FF55;to=#00AA00]>Trader <&color[#87CEEB]>Title!"
        - narrate "<&color[#87CEEB]>Equip it with <&f>/prefix -<&gt> Titles<&color[#87CEEB]>!"
        on player right clicks block with:Trader_Title_Voucher_Item using:off_hand:
        - determine cancelled

Trader_Title_Voucher_Item:
    type: item
    debug: false
    material: paper
    display name: <&gradient[from=#55FF55;to=#00AA00]>Trader <&f>Title
    lore:
    - <empty>
    - <&color[#87CEEB]>Allows you to redeem a rare Trader Title.