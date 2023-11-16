# Slimes drop slimeballs which are useful in redstone machines
PT_SpawnerCore_Slime:
  debug: false
  type: item
  material: slime_ball
  display name: <&e>Slime Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Slime
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Slime spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Slime_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SLIME|PT_SpawnerCore_Slime
    on SLIME spawns because SLIME_SPLIT:
      - flag <context.entity> from_spawner
    on player kills SLIME:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType slime
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Slime:++
        - drop PT_SpawnerCore_Slime <context.entity.location>