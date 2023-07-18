HowTo_Config:
    type: data
    debug: false
    # All Titles are &6 unless configured otherwise
    Caches:
        title: Caches
        information:
        - <&color[#87CEEB]>Right Click any block with a
        - <&color[#87CEEB]>Cache to be given a random
        - <&color[#87CEEB]>item from its loot table
    DiscordVerify:
        title: Discord Verification
        information:
        - <&color[#87CEEB]>Type your username in the Discord
        - <&6>#rank-claim <&color[#87CEEB]>channel and confirm
        - <&color[#87CEEB]>in-game with <&6>/discordverify confirm
    ChunkLoad:
        title: Chunk Loading
        information:
        - <&color[#87CEEB]>Each player gets 1 chunk they can keep
        - <&color[#87CEEB]>loaded while they are online.
        - <&color[#87CEEB]>Use <&6>/chunkload <&color[#87CEEB]>to do this.
        - <empty>
        - <&c>Anything that requires a
        - <&c>player will not work normally.
        - <&c>e.g. Spawners
    Dispose:
        title: Dispose
        information:
        - <&color[#87CEEB]>Type <&6>/dispose <&color[#87CEEB]>to open
        - <&color[#87CEEB]>the Dispose GUI. Place any items
        - <&color[#87CEEB]>you do not need and then close it.
        - <empty>
        - <&color[#87CEEB]>You can filter items that
        - <&color[#87CEEB]>this GUI will destroy to prevent
        - <&color[#87CEEB]>accidents. <&6>/disposefilter
    Instabreak:
        title: Instabreak
        information:
        - <&color[#87CEEB]>Instabreak is usable in
        - <&color[#87CEEB]>the Mapart World. You can
        - <&color[#87CEEB]>enable it with <&6>/instabreak
        - <empty>
        - <&color[#87CEEB]>It will not work outside
        - <&color[#87CEEB]>of the Mapart World.
    ShulkerUnpack:
        title: Shulker Unpacking
        information:
        - <&color[#87CEEB]>Shift + Right Click a Container with a
        - <&color[#87CEEB]>Shulker Box to transfer its contents.
        - <&color[#87CEEB]>Enable this with <&6>/shulkerunpack
    SilentMobs:
        title: Mob Silencing
        information:
        - <&c>Unlocked at Philosopher Rank
        - <empty>
        - <&color[#87CEEB]>Look at a mob and type
        - <&6>/silent <&color[#87CEEB]>to stop the
        - <&color[#87CEEB]>mob from making sounds.
    PrefixSuffix:
        title: Prefix and Suffix
        information:
        - <&color[#87CEEB]>Apply Prefixes and Suffixes
        - <&color[#87CEEB]>with the <&6>/title <&color[#87CEEB]>command.
        - <empty>
        - <&color[#87CEEB]>You can only apply one of
        - <&color[#87CEEB]>these if you have unlocked it.
    Kits:
        title: Kits
        information:
        - <&color[#87CEEB]>Right Click any block with a Kit
        - <&color[#87CEEB]>to open it. Left click to preview.
        - <empty>
        - <&color[#87CEEB]>You can unpack these into containers
        - <&color[#87CEEB]>like you can with Shulkers.
        - <&6>/kits unpack <&color[#87CEEB]>to enable this.
    FishBait:
        title: Fish Bait
        information:
        - <&color[#87CEEB]>Use <&6>/fishbait <&color[#87CEEB]>to
        - <&color[#87CEEB]>view your Fish Baits.
        - <empty>
        - <&color[#87CEEB]>Use <&6>/fishbait use <&color[#87CEEB]>to start
        - <&color[#87CEEB]>a competition. Uses 1 Fish Bait.
    Settlements:
        title: Settlements
        information:
        - <&a>[Wiki Link]
    Warps:
        title: Warps
        information:
        - <&a>[Wiki Link]
    Spawners:
        title: Spawners
        information:
        - <&a>[Wiki Link]
    Brewery:
        title: Brewery
        information:
        - <&a>[Wiki Link]
    Jobs:
        title: Jobs
        information:
        - <&a>[Wiki Link]
    AuctionHouse:
        title: Auction House
        information:
        - <&a>[Wiki Link]
    ChestShops:
        title: Chest Shops
        information:
        - <&a>[Wiki Link]
    ShopLocator:
        title: Chest Shop Locator
        information:
        - <&a>[Wiki Link]
    Ranks:
        title: Ranks
        information:
        - <&a>[Wiki Link]
    Quests:
        title: Quests
        information:
        - <&a>[Wiki Link]
    Skills:
        title: EcoSkills
        information:
        - <&a>[Wiki Link]
    Pets:
        title: EcoPets
        information:
        - <&a>[Wiki Link]
    Enchants:
        title: EcoEnchants
        information:
        - <&a>[Wiki Link]
    CustomItems:
        title: Custom Items
        information:
        - <&a>[Wiki Link]
    Elevators:
        title: Elevators
        information:
        - <&a>[Wiki Link]
    Mapart:
        title: Mapart
        information:
        - <&a>[Wiki Link]

HowTo_Command:
    type: command
    debug: false
    name: howto
    description: Information on how to use server features
    usage: /howto [topic]
    tab completions:
      1: <script[HowTo_Config].list_keys.exclude[type|debug]>
    script:
    - define topicname <context.args.first.if_null[null]>
    - if <script[HowTo_Config].list_keys.exclude[type|debug].contains[<[topicname]>].not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Invalid Topic Specified"
        - stop

    - define topic <script[HowTo_Config].parsed_key[<[topicname]>]>
    - narrate <empty>
    - narrate "<&color[#87CEEB]>-------- <&6><[topic].get[title].if_null[<[topicname]>]> <&color[#87CEEB]>--------"
    - narrate <empty>
    - narrate "<[topic].get[information].separated_by[<n>].if_null[<[topicname]>]>"
    - narrate <empty>
    - narrate "<&color[#87CEEB]>-------- <&6><[topic].get[title].if_null[<[topicname]>]> <&color[#87CEEB]>--------"
    - narrate <empty>