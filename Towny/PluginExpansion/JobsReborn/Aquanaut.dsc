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
                    - define income <script.data_key[data.bucket.axolotl.income]>
                    - define exp <script.data_key[data.bucket.axolotl.experience]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Tadpole Bucket
                - case tadpole_bucket:
                    # Define Income and EXP for easy reference
                    - define income <script.data_key[data.bucket.tadpole.income]>
                    - define exp <script.data_key[data.bucket.tadpole.experience]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Cod Bucket
                - case cod_bucket:
                    # Define Income and EXP for easy reference
                    - define income <script.data_key[data.bucket.cod.income]>
                    - define exp <script.data_key[data.bucket.cod.experience]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Salmon Bucket
                - case salmon_bucket:
                    # Define Income and EXP for easy reference
                    - define income <script.data_key[data.bucket.salmon.income]>
                    - define exp <script.data_key[data.bucket.salmon.experience]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Pufferfish Bucket
                - case pufferfish_bucket:
                    # Define Income and EXP for easy reference
                    - define income <script.data_key[data.bucket.pufferfish.income]>
                    - define exp <script.data_key[data.bucket.pufferfish.experience]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>
                # If Tropical Fish Bucket
                - case tropical_fish_bucket:
                    # Define Income and EXP for easy reference
                    - define income <script.data_key[data.bucket.tropical_fish.income]>
                    - define exp <proc[AquanautAddonExperience].context[<script.data_key[data.bucket.tropical_fish.experience]>]>
                    # Add values
                    - adjust <player.job[Aquanaut]> xp:<player.job[aquanaut].xp.if_null[0].add[<[exp]>]>
                    - money give quantity:<[income]>

AquanautAddonIncome:
  type: procedure
  definitions: income
  script:
  - determine true

AquanautAddonExperience:
  type: procedure
  definitions: experience
  script:
  - determine true