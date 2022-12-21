DeathTop_Command:
    type: command
    debug: false
    name: deathtop
    description: Shows the players with the most deaths
    usage: /deathtop
    permission: poleis.user.deathtop
    script:
    - define list <server.players.highest[statistic[deaths]].count[10]>
    - narrate "<&color[#87CEEB]><&l><&m>-----<&6> DeathTop <&color[#87CEEB]><&l><&m>-----"
    - narrate "<&color[#87CEEB]>1. <&6><[list].get[1].name><&co> <&color[#87CEEB]><[list].get[1].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>2. <&6><[list].get[2].name><&co> <&color[#87CEEB]><[list].get[2].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>3. <&6><[list].get[3].name><&co> <&color[#87CEEB]><[list].get[3].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>4. <&6><[list].get[4].name><&co> <&color[#87CEEB]><[list].get[4].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>5. <&6><[list].get[5].name><&co> <&color[#87CEEB]><[list].get[5].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>6. <&6><[list].get[6].name><&co> <&color[#87CEEB]><[list].get[6].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>7. <&6><[list].get[7].name><&co> <&color[#87CEEB]><[list].get[7].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>8. <&6><[list].get[8].name><&co> <&color[#87CEEB]><[list].get[8].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>9. <&6><[list].get[9].name><&co> <&color[#87CEEB]><[list].get[9].statistic[deaths]>"
    - narrate "<&color[#87CEEB]>10. <&6><[list].get[10].name><&co> <&color[#87CEEB]><[list].get[10].statistic[deaths]>"
    - narrate "<&color[#87CEEB]><&l><&m>-----<&6> DeathTop <&color[#87CEEB]><&l><&m>-----"