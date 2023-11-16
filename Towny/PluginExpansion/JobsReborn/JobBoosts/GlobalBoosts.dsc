GlobalEXPBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&b>Global EXP Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Global EXP Boost for <&b>30 Minutes
    flags:
      boost: 25
      duration: 30m
    mechanisms:
      custom_model_data: 101

GlobalIncomeBoost_Item:
    type: item
    debug: false
    material: paper
    display name: <&a>Global Income Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Global Income Boost for <&b>30 Minutes
    flags:
      boost: 25
      duration: 30m
    mechanisms:
      custom_model_data: 102

CreateGlobalEXP_Proc:
  type: procedure
  definitions: boost|duration
  script:
  - define lore "<&e>A <&b><[boost]><&pc> <&e>Global EXP Boost for <&b><[duration]> Minutes"
  - define item <item[globalexpboost_item].with_flag[boost:<[boost]>].with_flag[duration:<[duration]>m].with[lore=<[lore]>]>
  - determine <[item]>

CreateGlobalIncome_Proc:
  type: procedure
  definitions: boost|duration
  script:
  - define lore "<&e>A <&b><[boost]><&pc> <&e>Global Income Boost for <&b><[duration]> Minutes"
  - define item <item[globalincomeboost_item].with_flag[boost:<[boost]>].with_flag[duration:<[duration]>m].with[lore=<[lore]>]>
  - determine <[item]>