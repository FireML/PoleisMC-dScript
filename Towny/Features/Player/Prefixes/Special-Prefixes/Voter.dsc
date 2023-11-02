Voter_Title_Handler:
    type: world
    debug: false
    events:
        after votingplugin vote chance:0.01:
        - if <player.exists> && <player.has_permission[poleis.title.voter].not>:
            - permission add poleis.title.voter
            - narrate "<proc[ServerName]> <&color[#87CEEB]>You have been awarded the <&gradient[from=#0ea4da;to=#6ec8e8]>Voter <&color[#87CEEB]>Title!"
            - narrate "<&color[#87CEEB]>Equip it with <&f>/prefix -<&gt> Titles<&color[#87CEEB]>!"