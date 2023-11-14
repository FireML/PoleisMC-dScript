PT_SpawnerCore_Squid:
  type: item
  debug: false
  material: ink_sac
  display name: <&e>Squid Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Squid
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Squid spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Squid_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:SQUID|PT_SpawnerCore_Squid
    on player kills squid:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType squid
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Squid:++
        - drop PT_SpawnerCore_Squid <context.entity.location>