EMFPinata_Data:
    type: data
    debug: false
    ## Rarity Config
    rarities:
      common:
        entity: Llama
        name: <&7><&l>COMMON <&7>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: GRAY
        health: 20
        rewards:
        - tube_coral_block:16
        - brain_coral_block:16
        - bubble_coral_block:16
        - fire_coral_block:16
        - horn_coral_block:16
        - ink_sac:32
        - sea_pickle:8
        - tube_coral_fan:4
        - brain_coral_fan:4
        - bubble_coral_fan:4
        - fire_coral_fan:4
        - horn_coral_fan:4

      uncommon:
        entity: Llama
        name: <&a><&l>UNCOMMON <&a>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: GREEN
        health: 40
        rewards:
        - prismarine_shard:16
        - kelp:32
        - nautilus_shell:2
        - tube_coral:4
        - brain_coral:4
        - bubble_coral:4
        - fire_coral:4
        - horn_coral:4

      rare:
        entity: Llama
        name: <&b><&l>RARE <&b>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: AQUA
        health: 80
        rewards:
        - tube_coral:4
        - brain_coral:4
        - bubble_coral:4
        - fire_coral:4
        - horn_coral:4
        - nautilus_shell:2

      epic:
        entity: Llama
        name: <&d><&l>EPIC <&d>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: LIGHT_PURPLE
        health: 200
        rewards:
        - sponge:2
        - lily_pad:2
        - glow_ink_sac:2
        - conduit:1
        - heart_of_the_sea:1
        - turtle_helmet:1

      legendary:
        entity: Llama
        name: <&6><&l>LEGENDARY <&6>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: GOLD
        health: 500
        rewards:
        - conduit:1
        - trident:1
        - sponge:16
        - heart_of_the_sea:1
        - turtle_helmet:1
        - tube_coral_block:32
        - brain_coral_block:32
        - bubble_coral_block:32
        - fire_coral_block:32
        - horn_coral_block:32
        - tube_coral_fan:8
        - brain_coral_fan:8
        - bubble_coral_fan:8
        - fire_coral_fan:8
        - horn_coral_fan:8

      ## More Rarities can be added
      #mythical:
      #  entity: Llama
      #  name: <&c><&l>LEGENDARY <&c>Piñata
      #  glow_color: RED
      #  health: 1000
      #  rewards:
      #  - stone:10