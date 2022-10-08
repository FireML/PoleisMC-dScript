AR_BrewBook_Treasure:
  type: world
  debug: false
  data:
    Books:
      Common:
      - AR_BrewBook_acacia_woodfin_beer
      - AR_BrewBook_amethyst_whiskey
      - AR_BrewBook_apple_juice
      - AR_BrewBook_bamboo_umeshu
      - AR_BrewBook_marg
      - AR_BrewBook_birch_woodfin_beer
      - AR_BrewBook_chocolate_liquor
      - AR_BrewBook_chorus_gin
      - AR_BrewBook_dark_oak_woodfin_beer
      - AR_BrewBook_flower_medley
      - AR_BrewBook_getcola
      - AR_BrewBook_glow_squid_vodka
      - AR_BrewBook_jungle_woodfin_beer
      - AR_BrewBook_lazuli_cider
      - AR_BrewBook_lemonade
      - AR_BrewBook_melon_juice
      - AR_BrewBook_metal_mead
      - AR_BrewBook_oak_woodfin_beer
      - AR_BrewBook_orange_juice
      - AR_BrewBook_peppermint_rum
      - AR_BrewBook_plum_juice
      - AR_BrewBook_rosewood_tea
      - AR_BrewBook_sparkling_water
      - AR_BrewBook_spider_mead
      - AR_BrewBook_spruce_woodfin_beer
      - AR_BrewBook_squid_vodka
      Uncommon:
      - AR_BrewBook_accomplishment_brew
      - AR_BrewBook_bone_broth
      - AR_BrewBook_caramel_mocha
      - AR_BrewBook_cryogenic_coffee
      - AR_BrewBook_deep_sea_belssing
      - AR_BrewBook_enchancement_potion
      - AR_BrewBook_evil_brandy
      - AR_BrewBook_famine_potion
      - AR_BrewBook_glistering_cider
      - AR_BrewBook_glow_berry_margarita
      - AR_BrewBook_happy_lemon
      - AR_BrewBook_meat_puree
      - AR_BrewBook_pumpkin_spice_latte
      - AR_BrewBook_really_sad_brew
      - AR_BrewBook_remembrance_potion
      - AR_BrewBook_scorched_chocolate
      - AR_BrewBook_soberness_potion
      - AR_BrewBook_sunflower_lager
      - AR_BrewBook_tulip_quartz_wine
      Rare:
      - AR_BrewBook_chicken_borth
      - AR_BrewBook_cirrus_cordial
      - AR_BrewBook_dwarven_draught
      - AR_BrewBook_end_rod_rum
      - AR_BrewBook_kraken_rum
      - AR_BrewBook_lightning_lemonade
      - AR_BrewBook_potion_of_focus1
      - AR_BrewBook_potion_of_wealth1
      - AR_BrewBook_pumpkin_suop
      - AR_BrewBook_rally_rum
      - AR_BrewBook_shadow_elixir
      - AR_BrewBook_spectre_tincture
      - AR_BrewBook_sunflare_blitz
      - AR_BrewBook_velocity_9
      Epic:
      - AR_BrewBook_4shot_espresso
      - AR_BrewBook_angler_infusion
      - AR_BrewBook_hellfire_spirits
      - AR_BrewBook_moon_liquor
      - AR_BrewBook_potion_of_cleansing
      - AR_BrewBook_potion_of_focus2
      - AR_BrewBook_potion_of_wealth2
      - AR_BrewBook_rainbow_cocktail
      - AR_BrewBook_sparkling_berry_juice
      - AR_BrewBook_zombie_juice
      Legendary:
      - AR_BrewBook_aetheric_spirits
      - AR_BrewBook_death_omen
      - AR_BrewBook_gravity_81
      - AR_BrewBook_iced_caramel
      - AR_BrewBook_pink_lemondae
      - AR_BrewBook_potion_of_focus3
      - AR_BrewBook_potion_of_wealth3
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
      - if <[roll].is_less_than[<script.data_key[data.Chances.Legendary.Initial]>]> && <script.data_key[data.Books.Legendary].size> > 0:
        - define inclusions:->:<script.data_key[data.Books.Legendary].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Legendary.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Epic.Initial]>]> && <script.data_key[data.Books.Epic].size> > 0:
        - define inclusions:->:<script.data_key[data.Books.Epic].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Epic.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Rare.Initial]>]> && <script.data_key[data.Books.Rare].size> > 0:
        - define inclusions:->:<script.data_key[data.Books.Rare].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Rare.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Uncommon.Initial]>]> && <script.data_key[data.Books.Uncommon].size> > 0:
        - define inclusions:->:<script.data_key[data.Books.Uncommon].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Uncommon.Continue]>]>:
          - define continue false
        - while next
      - define roll <util.random_decimal>
      - if <[roll].is_less_than[<script.data_key[data.Chances.Common.Initial]>]> && <script.data_key[data.Books.Common].size> > 0:
        - define inclusions:->:<script.data_key[data.Books.Common].random>
        - if <util.random_decimal.is_more_than_or_equal_to[<script.data_key[data.Chances.Common.Continue]>]>:
          - define continue false
        - while next
      - define continue false
    - if <[inclusions].size> > 0:
      - determine LOOT:<context.items.include[<[inclusions]>]>
