# Ghasts drop ghast tears used for ender crystals and regen potions
PT_SpawnerCore_Ghast:
  debug: false
  type: item
  material: ghast_tear
  display name: <&e>Ghast Core
  mechanisms:
    custom_model_data: 1
    hides:
    - ENCHANTS
  enchantments:
  - unbreaking:10
  lore:
  - <&f>Mob Type: <&6>Ghast
  - <&f>Shard Tier: <&6>4
  - <empty>
  - Used to craft a Ghast spawner
  - <&f>[<&6><&l>Legendary<&f>]
PT_SpawnerCore_Ghast_Register:
  type: world
  debug: false
  events:
    on custom event id:PT_register_spawner_modules:
      - run PT_Spawners_registerCore def:GHAST|PT_SpawnerCore_Ghast
    on GHAST dies cause:projectile:
      - stop if:<context.entity.has_flag[from_spawner]>
      - stop if:<context.entity.has_flag[fireballed].not>
      - if <util.random.int[1].to[192]> <= <proc[PT_Spawners_BoostThreshold].context[1|Cores|<context.entity.flag[fireballed]>]>:
        - define shooter <context.projectile.shooter>
        - if <[shooter]> matches <server.online_players>:
          - give PT_SpawnerCore_Ghast to:<context.projectile.shooter.inventory>
        - else:
          - determine <context.drops.include_single[PT_SpawnerCore_Ghast]>
    on FIREBALL hits GHAST:
      - stop if:<context.shooter.is_player.not>
      - flag <context.hit_entity> fireballed:<context.shooter>