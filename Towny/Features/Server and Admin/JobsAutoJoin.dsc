JobsAutoJoin:
    type: world
    debug: false
    events:
        after player joins:
        - if <player.has_flag[AutoJoined].not>:
            - flag player AutoJoined
            - jobs join adventurer player:<player>
            - jobs join aquanaut player:<player>
            - jobs join blacksmith player:<player>
            - jobs join builder player:<player>
            - jobs join chef player:<player>
            - jobs join digger player:<player>
            - jobs join farmer player:<player>
            - jobs join hellwalker player:<player>
            - jobs join miner player:<player>
            - jobs join voidborn player:<player>
            - jobs join wizard player:<player>
            - jobs join woodcutter player:<player>