PT_SpawnerCore_Turtle:
  type: item
  debug: false
  material: turtle_egg
  display name: <&e>Turtle Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventPlace: true
  lore:
  - <&f>Mob Type: <&6>Turtle
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Turtle spawner
  - <&f>[<&a>Uncommon<&f>]
PT_SpawnerCore_Turtle_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:TURTLE|PT_SpawnerCore_Turtle
    on player kills turtle:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType turtle
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Turtle:++
        - drop PT_SpawnerCore_Turtle <context.entity.location>