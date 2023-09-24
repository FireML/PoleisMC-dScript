VoteParty_Announce:
    type: world
    debug: false
    events:
        after internal bukkit event event:com.bencodez.votingplugin.events.PlayerVoteEvent:
        - if <placeholder[votingplugin_votepartyvotesneeded].mod[10]> == 0:
          - announce "<&color[#0de2e8]><&l>Poleis<&f><&l>MC <&7>» <&f>Vote Party in <&6><placeholder[votingplugin_votepartyvotesneeded]> <&f>votes!"
