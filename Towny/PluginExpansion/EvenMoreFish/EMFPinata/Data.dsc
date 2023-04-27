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
        - stone:10

      uncommon:
        entity: Llama
        name: <&a><&l>UNCOMMON <&a>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: GREEN
        health: 40
        rewards:
        - stone:10

      rare:
        entity: Llama
        name: <&b><&l>RARE <&b>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: AQUA
        health: 80
        rewards:
        - stone:10

      epic:
        entity: Llama
        name: <&d><&l>EPIC <&d>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: LIGHT_PURPLE
        health: 200
        rewards:
        - stone:10

      legendary:
        entity: Llama
        name: <&6><&l>LEGENDARY <&6>Piñata
        # Glow Color must come from https://hub.spigotmc.org/javadocs/spigot/org/bukkit/ChatColor.html
        glow_color: GOLD
        health: 500
        rewards:
        - stone:10

      ## More Rarities can be added
      #mythical:
      #  entity: Llama
      #  name: <&c><&l>LEGENDARY <&c>Piñata
      #  glow_color: RED
      #  health: 1000
      #  rewards:
      #  - stone:10