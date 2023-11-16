# Ghasts drop ghast tears used for ender crystals and regen potions
PT_SpawnerCore_Ghast:
  debug: false
  type: item
  material: ghast_tear
  display name: <&e>Ghast Core
  mechanisms:
    custom_model_data: 601
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Ghast
  - <&f>Shard Tier: <&6>4
  - <empty>
  - <&f>Used to craft a Ghast spawner
  - <&f>[<&6>Legendary<&f>]

PT_SpawnerCore_Ghast_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:GHAST|PT_SpawnerCore_Ghast
    on player kills ghast:
      - stop if:<context.entity.has_flag[from_spawner]>
      - if <util.random.int[1].to[2048]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<player>]>:
        - define entityType ghast
        - inject pt_spawners_applycorecooldown
        - flag server SpawnerDrops.Cores.Ghast:++
        - if <player.is_online>:
          - give PT_SpawnerCore_Ghast to:<player.inventory>
        - else:
          - drop PT_SpawnerCore_Ghast <context.entity.location>