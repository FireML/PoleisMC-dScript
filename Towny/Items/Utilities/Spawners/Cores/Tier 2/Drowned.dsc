PT_SpawnerCore_Drowned:
  debug: false
  type: item
  material: nautilus_shell
  display name: <&e>Drowned Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Drowned
  - <&f>Shard Tier: <&6>2
  - <empty>
  - <&f>Used to craft a Drowned spawner
  - <&f>[<&9>Rare<&f>]

PT_SpawnerCore_Drowned_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:DROWNED|PT_SpawnerCore_Drowned
    on player kills drowned:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[512]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType drowned
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Drowned:++
        - drop PT_SpawnerCore_Drowned <context.entity.location>