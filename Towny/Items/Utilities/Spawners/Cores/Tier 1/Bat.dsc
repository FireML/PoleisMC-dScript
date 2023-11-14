PT_SpawnerCore_Bat:
  debug: false
  type: item
  material: chorus_fruit
  display name: <&e>Bat Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  flags:
    PreventConsume: true
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Bat
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Bat spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Bat_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:BAT|PT_SpawnerCore_Bat
    on player kills BAT:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType bat
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Bat:++
        - drop PT_SpawnerCore_Bat <context.entity.location>