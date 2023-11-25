Votelink_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&2><&l>Voting links!
    slots:
    - [] [] [] [] [votelink_information] [] [] [] []
    - [] [link_1] [link_2] [link_3] [link_4] [link_5] [link_6] [link_7] []
    - [] [] [] [link_8] [link_9] [link_10] [] [] []

votelink_information:
    type: item
    debug: false
    material: book
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://www.poleismc.com/voting.php
        gui: close
    display name: <&color[#87CEEB]>Information
    lore:
    - <empty>
    - <&color[#0de2e8]>Click me for the website
    - <&color[#0de2e8]>with all the links!
    - <empty>
    - <&color[#0de8ae]>Click on an icon below
    - <&color[#0de8ae]>to be sent a site's link!

link_1:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://minecraftservers.org/vote/654888
        gui: close
    mechanisms:
        quantity: 1
    display name: <&color[#87CCEB]>Minecraftservers.org
    lore:
    - <empty>

link_2:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://topminecraftservers.org/vote/34996
        gui: close
    mechanisms:
        quantity: 2
    display name: <&color[#87CCEB]>Topminecraftservers.org
    lore:
    - <empty>

link_3:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://topg.org/minecraft-servers/server-657005
        gui: close
    mechanisms:
        quantity: 3
    display name: <&color[#87CCEB]>Topg.org
    lore:
    - <empty>

link_4:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://minecraftlist.org/vote/30189
        gui: close
    mechanisms:
        quantity: 4
    display name: <&color[#87CCEB]>MinecraftList.org
    lore:
    - <empty>

link_5:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://servers-minecraft.net/server-poleis.25634
        gui: close
    mechanisms:
        quantity: 5
    display name: <&color[#87CCEB]>Servers-minecraft.net
    lore:
    - <empty>

link_6:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://www.planetminecraft.com/server/poleismc/vote/
        gui: close
    mechanisms:
        quantity: 6
    display name: <&color[#87CCEB]>Planetminecraft.com
    lore:
    - <empty>

link_7:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://best-minecraft-servers.co/server-poleismc.19087/vote
        gui: close
    mechanisms:
        quantity: 7
    display name: <&color[#87CCEB]>Best-minecraft-servers.co
    lore:
    - <empty>

link_8:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://minecraft-server-list.com/server/499290/vote/
        gui: close
    mechanisms:
        quantity: 8
    display name: <&color[#87CCEB]>Minecraft-server-list.com
    lore:
    - <empty>

link_9:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://minecraft.buzz/vote/8611
        gui: close
    mechanisms:
        quantity: 9
    display name: <&color[#87CCEB]>Minecraft.buzz
    lore:
    - <empty>

link_10:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://minecraft-mp.com/server/323897/vote/
        gui: close
    mechanisms:
        quantity: 10
    display name: <&color[#87CCEB]>Minecraft-mp.com
    lore:
    - <empty>

link_11:
    type: item
    debug: false
    material: chain
    flags:
        command: narrate {player} <proc[servername]> <&color[#87CEEB]>https://findmcserver.com/server/eSzXYGYbGW
        gui: close
    mechanisms:
        quantity: 10
    display name: <&color[#87CCEB]>findmcserver.com
    lore:
    - <empty>