PersonalEXPBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&b>Personal EXP Boost
    lore:
    - <&e>A <&b><player.flag[BoostPC].if_null[25]><&pc> <&e>Personal EXP Boost for <&b><player.flag[BoostMinutes].if_null[15]> Minutes
    flags:
      boost: <player.flag[BoostPC].if_null[25]>
      duration: <player.flag[BoostMinutes].if_null[15]>m
    mechanisms:
      custom_model_data: 3

PersonalIncomeBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&a>Personal Income Boost
    lore:
    - <&e>A <&b><player.flag[BoostPC].if_null[25]><&pc> <&e>Personal Income Boost for <&b><player.flag[BoostMinutes].if_null[15]> Minutes
    flags:
      boost: <player.flag[BoostPC].if_null[25]>
      duration: <player.flag[BoostMinutes].if_null[15]>m
    mechanisms:
      custom_model_data: 4