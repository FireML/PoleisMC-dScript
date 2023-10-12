MusicDisc_Cache:
    type: item
    debug: false
    material: jukebox
    display name: <&e>Music Disc Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      preventequip: true

MusicDisc_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:MusicDisc_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[MusicDisc_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

MusicDisc_Cache_Items:
    type: data
    debug: false
    items:
    - music_disc_13
    - music_disc_cat
    - music_disc_blocks
    - music_disc_chirp
    - music_disc_far
    - music_disc_mall
    - music_disc_mellohi
    - music_disc_stal
    - music_disc_strad
    - music_disc_ward
    - music_disc_11
    - music_disc_wait
    - music_disc_otherside
    - disc_fragment_5
    - music_disc_pigstep
    - music_disc_relic