## This is opened on /vote or /vote gui
Vote_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&2><&l>Vote for the server!
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [] [voting_links] [] [vote_top] [] [vote_counter] [] []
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
    ## If the player cannot vote, time until they can vote next on the site
    - <player.has_flag[voteCooldown_<element[MinecraftServers.org].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Minecraftservers.org
    - <player.has_flag[voteCooldown_<element[TopMinecraftServers].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Topminecraftservers.org
    - <player.has_flag[voteCooldown_<element[TopG.org].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Topg.org
    - <player.has_flag[voteCooldown_<element[MinecraftList].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>MinecraftList.org
    - <player.has_flag[voteCooldown_<element[Servers-Minecraft].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Servers-minecraft.net
    - <player.has_flag[voteCooldown_<element[PlanetMinecraft.com].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Planetminecraft.com
    - <player.has_flag[voteCooldown_<element[Best Minecraft Servers].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Best-minecraft-servers.co
    - <player.has_flag[voteCooldown_<element[MCSL].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Minecraft-server-list.com
    - <player.has_flag[voteCooldown_<element[Minecraft.Buzz].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Minecraft.buzz
    - <player.has_flag[voteCooldown_<element[Minecraft-MP.com].escaped>].if_true[<&c>Cannot].if_false[<&2>Can].if_null[<&c>Cannot]> <&f>vote on - <&color[#87CEEB]>Minecraft-mp.com
    - <empty>
    - <&f>Click me to go vote!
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
    - <proc[GetTop5Voter_Proc]>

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