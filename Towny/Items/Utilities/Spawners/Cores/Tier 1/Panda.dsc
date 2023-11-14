# Pandas can drop bamboo, but are a sought after mob
PT_SpawnerCore_Panda:
  debug: false
  type: item
  material: bamboo
  display name: <&e>Panda Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventPlace: true
    PreventEntityUse: true
    PreventConsume: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Panda
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Panda spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Panda_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:PANDA|PT_SpawnerCore_Panda
    on player kills PANDA:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType panda
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Panda:++
        - drop PT_SpawnerCore_Panda <context.entity.location>
    on PANDA breeds:
      - flag <context.child> from_spawner
      - stop if:<context.mother.has_flag[from_spawner]>
      - stop if:<context.father.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<entity[panda]>]>:
        - define entityType panda
        - if <context.breeder.is_player>:
          - define __player <context.breeder>
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Panda:++
        - drop PT_SpawnerCore_Panda <context.child.location>

Anti_Core_Pickup:
  type: world
  debug: false
  events:
    on panda picks up PT_SpawnerCore_Panda:
    - determine cancelled