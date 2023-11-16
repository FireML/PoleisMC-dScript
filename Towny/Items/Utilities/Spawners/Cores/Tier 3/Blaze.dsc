# Blazes can be used to infinitely fuel furnaces
# This justifies quite a high cost on their spawners
PT_SpawnerCore_Blaze:
  debug: false
  type: item
  material: blaze_powder
  display name: <&e>Blaze Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Blaze
  - <&f>Shard Tier: <&6>3
  - <empty>
  - <&f>Used to craft a Blaze spawner
  - <&f>[<&d>Epic<&f>]

PT_SpawnerCore_Blaze_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:BLAZE|PT_SpawnerCore_Blaze
    on player kills BLAZE:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType blaze
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Blaze:++
        - drop PT_SpawnerCore_Blaze <context.entity.location>
    on player breaks spawner:
      - stop if:<context.location.has_flag[spawner]>
      - stop if:<context.location.spawner_type.advanced_matches[BLAZE].not>
      - if <util.random.int[1].to[1024]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType blaze
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Blaze:++
        - drop PT_SpawnerCore_Blaze <context.location>