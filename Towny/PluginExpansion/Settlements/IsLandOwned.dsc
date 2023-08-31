# This will be null if it is not land or if no chunk is provided
GetOwnedLand_Proc:
    type: procedure
    definitions: chunk
    script:
    - determine <land[<[chunk].x>,<[chunk].z>,<[chunk].world.name>]>

IsOwnedLand_Proc:
    type: procedure
    definitions: chunk
    script:
    # To be safe
    - if <[chunk].exists.not>:
        - determine true
    # If it exists
    - determine <land[<[chunk].x>,<[chunk].z>,<[chunk].world.name>].exists>

IsResidentOfLand_Proc:
    type: procedure
    definitions: land|resident
    script:
    # To be safe
    - if <[land].exists.not> || <[resident].exists.not> || <[land].settlement.exists.not>:
        - determine false
    # If they exist
    - determine <[land].settlement.residents.contains[<[resident]>]>