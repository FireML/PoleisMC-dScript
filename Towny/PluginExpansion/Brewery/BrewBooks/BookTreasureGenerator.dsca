AR_BrewBook_Treasure:
  type: world
  debug: false
  data:
    # Rolls will occur from legendary down
    Chances:
      Common:
        Initial: 0.8
        Continue: 0.15
      Uncommon:
        Initial: 0.03
        Continue: 0.1
      Rare:
        Initial: 0.009
        Continue: 0.05
      Epic:
        Initial: 0.005
        Continue: 0.04
      Legendary:
        Initial: 0.002
        Continue: 0.03
  events:
    on loot generates:
    - define inclusions <list>
    - define continue true
    - while <[continue]>:
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Legendary.Initial]>]> && <util.scripts.parse[name].filter[contains[legendary_brewbook]].size> > 0:
        - define inclusions:->:<util.scripts.parse[name].filter[contains[legendary_brewbook]].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Legendary.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Epic.Initial]>]> && <util.scripts.parse[name].filter[contains[epic_brewbook]].size> > 0:
        - define inclusions:->:<util.scripts.parse[name].filter[contains[epic_brewbook]].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Epic.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Rare.Initial]>]> && <util.scripts.parse[name].filter[contains[rare_brewbook]].size> > 0:
        - define inclusions:->:<util.scripts.parse[name].filter[contains[rare_brewbook]].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Rare.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Uncommon.Initial]>]> && <util.scripts.parse[name].filter[contains[uncommon_brewbook]].size> > 0:
        - define inclusions:->:<util.scripts.parse[name].filter[contains[uncommon_brewbook]].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Uncommon.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Common.Initial]>]> && <util.scripts.parse[name].filter[contains[common_brewbook]].size> > 0:
        - define inclusions:->:<util.scripts.parse[name].filter[contains[common_brewbook]].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Common.Continue]>]>:
          - define continue false
        - while next
      - define continue false
    - if <[inclusions].size> > 0:
      - determine LOOT:<context.items.include[<[inclusions]>]>