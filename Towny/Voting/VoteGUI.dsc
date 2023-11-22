## This is opened on /vote or /vote gui
Vote_GUI:
    type: inventory
    inventory: chest
    gui: true
    title: <&2><&l>Vote for the server!
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [voting_links] [] [vote_top] [] [vote_next] [] [vote_counter] []
    - [] [] [] [vote_party] [] [vote_shop] [] [] []
    - [] [] [] [] [] [] [] [] []

voting_links:
    ## Include whether the player voted already
    ## When player clicks on this, it'll open another GUI with the same information, but the links all separated out
    type: item
    debug: false
    material: player_head
    flags:
        gui: votelink_GUI
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTNiYzdiMzM4OWQxZGM4NDdjNjZiYzM5NTczNzM5ZDViY2E1MmNlODliNDhkYWNhNTg0NGRmMTUyYzAwZGYyOSJ9fX0=
    display name: <&color[#32CD32]>Voting Links
    lore:
    - <empty>
    ## If the player can vote, show can, else show cannot
    ## Clicking this will open another gui with all the links that will prompt the player to go there.
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Minecraftservers.org
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Topminecraftservers.org
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Topg.org
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>MinecraftSservers.org
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Servers-minecraft.net
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Planetminecraft.com
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Best-minecraft-servers.co
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Minecraft-server-list.com
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Minecraft.buzz
    - <&2>Can <&f>/ <&c>Cannot <&f>vote on - <&color[#87CEEB]>Minecraft-mp.com
    - <empty>
    - <&f>Click me to go vote!
    - <empty>

## Next time player can vote on sites
vote_next:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODI3MWE0NzEwNDQ5NWUzNTdjM2U4ZTgwZjUxMWE5ZjEwMmIwNzAwY2E5Yjg4ZTg4Yjc5NWQzM2ZmMjAxMDVlYiJ9fX0=
    display name: <&color[#32CD32]>Time until next vote
    lore:
    ## Counter from last vote, if possible, otherwise generalized time on one line
    - <empty>
    - <&2>Shows you the time until you can vote on the link next to it.
    - <empty>
    - <&f>[TimeHere] for <&color[#87CEEB]>Minecraftservers.org
    - <&f>[TimeHere] for <&color[#87CEEB]>Topminecraftservers.org
    - <&f>[TimeHere] for <&color[#87CEEB]>Topg.org
    - <&f>[TimeHere] for <&color[#87CEEB]>MinecraftSservers.org
    - <&f>[TimeHere] for <&color[#87CEEB]>Servers-minecraft.net
    - <&f>[TimeHere] for <&color[#87CEEB]>Planetminecraft.com
    - <&f>[TimeHere] for <&color[#87CEEB]>Best-minecraft-servers.co
    - <&f>[TimeHere] for <&color[#87CEEB]>Minecraft-server-list.com
    - <&f>[TimeHere] for <&color[#87CEEB]>Minecraft.buzz
    - <&f>[TimeHere] for <&color[#87CEEB]>Minecraft-mp.com
    - <empty>

## How many votes the player has currently
vote_counter:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODg5ZWUwYjdmZWY5NTdlZDliNDY0NzU2ZTllNTYxNTQ2OGE5YzQwYzZjMGIxM2Y0NTFmMzNiNDEwMzg5MWVhYiJ9fX0=
    display name: <&color[#32CD32]>Vote Counter
    lore:
    - <empty>
    - <&f>Your total Votes<&co> <&b><server.flag[voting.allVotes.<player.if_null[]>].if_null[0]>
    - <&f>Server total Votes<&co> <&b><server.flag[voting.allVotes.global].if_null[0]>
    - <empty>

## Current top monthly voters
vote_top:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTg0N2ZkNTUxN2M3ZGU5MGU4OGM0YWE2YWNiZTI1MGVkNDJlOTI4ZDQ2YTY1M2I4MWUwOTU2ZTQ1OWU4Mjk1YSJ9fX0=
    display name: <&color[#32CD32]>Top Voters
    lore:
    - <empty>
    - <&f>1st for month<&co> total votes
    - <&f>2nd for month<&co> total votes
    - <&f>3rd for month<&co> total votes
    - <&f>4th for month<&co> total votes
    - <&f>5th for month<&co> total votes

vote_shop:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTFiZTRiNWI1OTJmZWUyMWE2NWUwZjkwMzAzOGM1MzMzYmUzODgyMzRhNDM3MzFkNGFkZmU1ZDU3ZDM2NDRlNSJ9fX0=
    display name: <&color[#32CD32]>Voting Shop
    lore:
    - <empty>
    - <&f>Click to open the shop
    - <&f>You have: <&color[#008B8B]><&l><player.flag[votePoints].if_null[Vote to get]> points!
    - <empty>
    flags:
      gui: VoteShop_GUI

vote_party:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDU2ZGYyZmYwNmUwNzEzODE5YWUwNjI4OTkxMzBhZTBiZmM2N2M1MTIxZGI3Y2U5NTFmNGFhYTNiMjBmMDcyYyJ9fX0=
    display name: <&color[#32CD32]>Vote Party Counter
    lore:
    - <empty>
    - <&color[#87CEEB]>Vote Party in<&co> <&6><script[Voting_Handler].data_key[data.voteparty].sub[<server.flag[voting.voteparty].if_null[0]>]> votes<&color[#87CEEB]>!
    - <empty>
    - <&f>Vote at least once to get a
    - <&e>Voting Cache
    - <&f>when a vote party is reached!
    - <empty>
    - <&c>Ensure you have a free spot in your
    - <&c>inventory to receive this offline!
    - <empty>