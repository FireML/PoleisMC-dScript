TestEvents:
    type: world
    debug: false
    events:
        on player damages !bedrock with:item_flagged:instabreak:
        - determine passively instabreak
        on player right clicks chest location_flagged:stopsortingpls:
        - execute as_player "chestsort off" if:<placeholder[chestsort_sortingenabled]>