# This is dropped by Zombies, Zombie Villagers, and Husks because they all have the same drops.

PT_SpawnerCore_Zombie:
  debug: false
  type: item
  material: rotten_flesh
  display name: <&e>Zombie Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  flags:
    PreventConsume: true
  lore:
  - <&f>Mob Type: <&6>Zombie
  - <&f>Shard Tier: <&6>1
  - <empty>
  - <&f>Used to craft a Zombie spawner
  - <&f>[<&a>Uncommon<&f>]

PT_SpawnerCore_Zombie_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:ZOMBIE|PT_SpawnerCore_Zombie
    on player breaks spawner:
      - stop if:<context.location.has_flag[spawner]>
      - stop if:<context.location.spawner_type.advanced_matches[ZOMBIE].not>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType zombie
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Zombie:++
        - drop PT_SpawnerCore_Zombie <context.location>
    on player kills ZOMBIE|HUSK|ZOMBIE_VILLAGER:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[256]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType zombie
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Zombie:++
        - drop PT_SpawnerCore_Zombie <context.entity.location>