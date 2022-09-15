LoadWorlds:
    type: world
    debug: false
    events:
        on server prestart:
        - createworld Kingdoms
        - createworld Kingdoms_Nether environment:NETHER
        - createworld Resource
        - createworld Resource_nether environment:NETHER
        - createworld Resource_the_end environment:THE_END
        - createworld Events worldtype:FLAT
