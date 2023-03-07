SeafarerJobAddon:
    type: world
    debug: false
    data:
      ## Config Start ##
      Bucket:
        axolotl:
          income: 2
          experience: 1.25
        tadpole:
          income: 2
          experience: 1.25
        cod:
          income: 2
          experience: 1.25
        salmon:
          income: 2
          experience: 1.25
        pufferfish:
          income: 2
          experience: 1.25
        tropical_fish:
          income: 2
          experience: 1.25
        ## Config End ##

    events:
        on player right clicks entity with:water_bucket:
        - ratelimit <player> 5t
        - stop if:<player.current_jobs.parse[name].contains[Seafarer].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.bucket].contains[<context.entity.name>]>:
            # Define the entity name for later use
            - define entity <context.entity.name>
            # Get the material name
            - wait 5t
            # Stop if the item isn't a mob bucket
            - stop if:<script.data_key[data.bucket].keys.contains[<player.item_in_hand.material.name.before[_bucket]>].not>
            # Define Income and EXP for easy reference
            - define income <proc[SeafarerAddonIncome].context[<script.data_key[data.bucket.<[entity]>.income]>|<player>]>
            - define exp <proc[SeafarerAddonExperience].context[<script.data_key[data.bucket.<[entity]>.experience]>|<player>]>
            # Add values
            - adjust <player.job[Seafarer]> xp:<player.job[seafarer].xp.if_null[0].add[<[exp]>]>
            - money give quantity:<[income]>
            - if <player.has_flag[jobbossbarcooldown].not>:
              - flag <player> jobbossbarcooldown expire:6s
              - bossbar <player.uuid>JobNotif players:<player> color:BLUE "title:<&f>Lvl <player.job[Seafarer].level> <&color[#0202ab]>Seafarer<&co> <player.job[Seafarer].xp.add[<[exp]>].round_to[3]>/<player.job[Seafarer].max_xp.round_to[3]> <&7>(<&f>+<[exp].round_to[3]><&7>)"
              - wait 2s
              - bossbar <player.uuid>JobNotif players:<player> remove

SeafarerAddonIncome:
  type: procedure
  debug: false
  definitions: income|player
  script:
  - define afterformula <proc[jobincomeprogression].context[<[income]>|Seafarer]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Seafarer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>

SeafarerAddonExperience:
  type: procedure
  debug: false
  definitions: experience|player
  script:
  - define afterformula <[experience]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Seafarer].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>