AquanautJobAddon:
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
        - stop if:<player.current_jobs.parse[name].contains[Aquanaut].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.bucket].contains[<context.entity.name>]>:
            # Define the entity name for later use
            - define entity <context.entity.name>
            # Get the material name
            - wait 5t
            # Stop if the item isn't a mob bucket
            - stop if:<script.data_key[data.bucket].keys.contains[<player.item_in_hand.material.name.before[_bucket]>].not>
            # Define Income and EXP for easy reference
            - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.<[entity]>.income]>|<player>]>
            - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.<[entity]>.experience]>|<player>]>
            # Add values
            - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
            - money give quantity:<[income]>

AquanautAddonIncome:
  type: procedure
  debug: false
  definitions: income|player
  script:
  - define afterformula <[player].job[Aquanaut].level.mul[<element[0.5].mul[<[income]>]>].add[0.5]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Aquanaut].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>

AquanautAddonExperience:
  type: procedure
  debug: false
  definitions: experience|player
  script:
  - define afterformula <[experience]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Aquanaut].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>