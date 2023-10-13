# This will be null if it is not land or if no chunk is provided
GetOwnedLand_Proc:
    type: procedure
    definitions: chunk
    script:
    - determine <[chunk].land>

IsOwnedLand_Proc:
    type: procedure
    definitions: chunk
    script:
    # To be safe
    - if <[chunk].exists.not>:
        - determine true
    # If it exists
    - determine <[chunk].land.exists>

IsResidentOfSettlement_Proc:
    type: procedure
    definitions: location|player
    script:
    # To be safe
    - if <[location].exists.not> || <[player].exists.not>:
        - determine false
    # If they exist
    - determine true if:<[location].land.exists.not>
    - determine <[location].land.settlement.is_resident[<[player].resident>]>