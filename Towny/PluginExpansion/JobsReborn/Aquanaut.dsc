AquanautJobAddon:
    type: world
    data:
      ## Config Start ##
      Bucket:
        axolotl:
          income: 1
          experience: 1
        tadpole:
          income: 1
          experience: 1
        cod:
          income: 1
          experience: 1
        salmon:
          income: 1
          experience: 1
        pufferfish:
          income: 1
          experience: 1
        tropical_fish:
          income: 1
          experience: 1
        ## Config End ##

    events:
        on player right clicks entity with:water_bucket:
        - ratelimit <player> 5t
        - stop if:<player.current_jobs.parse[name].contains[Aquanaut].not>
        # Check if the new item is a bucket of aquatic mob
        - if <script.data_key[data.bucket].contains[<context.entity.name>]>:
            # Get the material name
            - wait 5t
            - choose <player.item_in_hand.material.name>:
                # If Axolotl Bucket
                - case axolotl_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.axolotl.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.axolotl.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Tadpole Bucket
                - case tadpole_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.tadpole.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.tadpole.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Cod Bucket
                - case cod_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.cod.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.cod.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Salmon Bucket
                - case salmon_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.salmon.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.salmon.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Pufferfish Bucket
                - case pufferfish_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.pufferfish.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.pufferfish.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Tropical Fish Bucket
                - case tropical_fish_bucket:
                    # Define Income and EXP for easy reference
                    - define income <proc[AquanautAddonIncome].context[<script.data_key[data.bucket.tropical_fish.income]>|<player>]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.tropical_fish.experience]>|<player>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>

AquanautAddonIncome:
  type: procedure
  definitions: income|player
  script:
  - define afterformula <[income].add[<[income].mul[<player.job[Aquanaut].level.sub[1]>].mul[0.007]>]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Aquanaut].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<player.flag[IncomeBoost].if_null[1]>]>
  - determine <[afterjobboost]>

AquanautAddonExperience:
  type: procedure
  definitions: experience|player
  script:
  - define afterformula <[experience]>
  - define afterspecialization <[afterformula].mul[<[player].flag[Specializations].if_null[null].contains[Aquanaut].if_true[1.50].if_false[<[afterformula]>]>]>
  - define afterjobboost <[afterspecialization].mul[<[player].flag[XPBoost].is[more].than[0].if_true[<player.flag[XPBoost]>].if_false[<[afterspecialization]>].if_null[<[afterspecialization]>]>]>
  - determine <[afterjobboost]>