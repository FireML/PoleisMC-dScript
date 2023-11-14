PersonalEXPBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&b>Personal EXP Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Personal EXP Boost for <&b>15 Minutes
    flags:
      boost: 25
      duration: 15m
    mechanisms:
      custom_model_data: 103

PersonalIncomeBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&a>Personal Income Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Personal Income Boost for <&b>15 Minutes
    flags:
      boost: 25
      duration: 15m
    mechanisms:
      custom_model_data: 104

CreatePersonalEXP_Proc:
  type: procedure
  definitions: boost|duration
  script:
  - define lore "<&e>A <&b><[boost]><&pc> <&e>Personal EXP Boost for <&b><[duration]> Minutes"
  - define item <item[personalexpboost_item].with_flag[boost:<[boost]>].with_flag[duration:<[duration]>m].with[lore=<[lore]>]>
  - determine <[item]>

CreatePersonalIncome_Proc:
  type: procedure
  definitions: boost|duration
  script:
  - define lore "<&e>A <&b><[boost]><&pc> <&e>Personal Income Boost for <&b><[duration]> Minutes"
  - define item <item[personalincomeboost_item].with_flag[boost:<[boost]>].with_flag[duration:<[duration]>m].with[lore=<[lore]>]>
  - determine <[item]>