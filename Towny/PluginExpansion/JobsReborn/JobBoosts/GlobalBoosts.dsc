GlobalEXPBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&b>Global EXP Boost
    lore:
    - <&e>A <&b><player.flag[BoostPC].if_null[25]><&pc> <&e>Global EXP Boost for <&b><player.flag[BoostMinutes].if_null[30]> Minutes
    flags:
      boost: <player.flag[BoostPC].if_null[25]>
      duration: <player.flag[BoostMinutes].if_null[30]>m
    mechanisms:
      custom_model_data: 1

GlobalIncomeBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&a>Global Income Boost
    lore:
    - <&e>A <&b><player.flag[BoostPC].if_null[25]><&pc> <&e>Global Income Boost for <&b><player.flag[BoostMinutes].if_null[30]> Minutes
    flags:
      boost: <player.flag[BoostPC].if_null[25]>
      duration: <player.flag[BoostMinutes].if_null[30]>m
    mechanisms:
      custom_model_data: 2