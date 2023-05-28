TestEvents:
    type: world
    debug: false
    events:
        on player damages !bedrock with:item_flagged:instabreak:
        - determine passively instabreak
        on reload scripts:
        - announce to_ops "<&7><&o><&lb>Server<&co> Denizen Scripts Reloaded<&rb>"
        on player right clicks chest location_flagged:stopsortingpls:
        - execute as_player "chestsort off" if:<placeholder[chestsort_sortingenabled]>