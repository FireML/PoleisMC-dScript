HowTo_Config:
    type: data
    debug: false
    # All Titles are &6 unless configured otherwise
    Caches:
        title: Caches
        information:
        - <&b>Right Click any block with a
        - <&b>Cache to be given a random
        - <&b>item from its loot table
    DiscordVerify:
        title: Discord Verification
        information:
        - <&b>Type your username in the Discord
        - <&6>#rank-claim <&b>channel and confirm
        - <&b>in-game with <&6>/discordverify confirm
    ChunkLoad:
        title: Chunk Loading
        information:
        - <&b>Each player gets 1 chunk they can keep
        - <&b>loaded while they are online.
        - <&b>Use <&6>/chunkload <&b>to do this.
        - <empty>
        - <&c>Anything that requires a
        - <&c>player will not work normally.
        - <&c>e.g. Spawners
    Dispose:
        title: Dispose
        information:
        - <&b>Type <&6>/dispose <&b>to open
        - <&b>the Dispose GUI. Place any items
        - <&b>you do not need and then close it.
        - <empty>
        - <&b>You can filter items that
        - <&b>this GUI will destroy to prevent
        - <&b>accidents. <&6>/disposefilter
    Instabreak:
        title: Instabreak
        information:
        - <&b>Instabreak is usable in
        - <&b>the Mapart World. You can
        - <&b>enable it with <&6>/instabreak
        - <empty>
        - <&b>It will not work outside
        - <&b>of the Mapart World.
    ShulkerUnpack:
        title: Shulker Unpacking
        information:
        - <&b>Shift + Right Click a Container with a
        - <&b>Shulker Box to transfer its contents.
        - <&b>Enable this with <&6>/shulkerunpack
    SilentMobs:
        title: Mob Silencing
        information:
        - <&c>Unlocked at Philosopher Rank
        - <empty>
        - <&b>Look at a mob and type
        - <&6>/silent <&b>to stop the
        - <&b>mob from making sounds.
    PrefixSuffix:
        title: Prefix and Suffix
        information:
        - <&b>Apply Prefixes and Suffixes
        - <&b>with the <&6>/title <&b>command.
        - <empty>
        - <&b>You can only apply one of
        - <&b>these if you have unlocked it.
    Kits:
        title: Kits
        information:
        - <&b>Right Click any block with a Kit
        - <&b>to open it. Left click to preview.
        - <empty>
        - <&b>You can unpack these into containers
        - <&b>like you can with Shulkers.
        - <&6>/kits unpack <&b>to enable this.
    FishBait:
        title: Fish Bait
        information:
        - <&b>Use <&6>/fishbait <&b>to
        - <&b>view your Fish Baits.
        - <empty>
        - <&b>Use <&6>/fishbait use <&b>to start
        - <&b>a competition. Uses 1 Fish Bait.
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