-- NO LAG 2.0 + FPS BOOSTER - CPU & AI LITE (Workshop 3766377228)
-- Portado para os namespaces do HOI4 1.19; valores existentes mais agressivos foram preservados.

--Game
NDefines.NGame.COMBAT_LOG_MAX_MONTHS = 3 --12
NDefines.NGame.MESSAGE_TIMEOUT_DAYS = 9					     	 -- WAS 60 	| less messages lying around at the top of your screen
NDefines.NGame.LAG_DAYS_FOR_LOWER_SPEED = 225 --10
NDefines.NGame.LAG_DAYS_FOR_PAUSE = 250 --25
NDefines.NGame.DECISION_ALERT_TIMEOUT_DAYS = 14 -- vanilla 30
NDefines.NGame.MISSION_REMOVE_FROM_INTERFACE_DEFAULT = 3 -- useless
NDefines.NResistance.GARRISON_LOG_MAX_MONTHS = 0 -- garrison log gets deleted after X months
NDefines.NGame.GAME_SPEED_SECONDS = { 0.35, 0.15, 0.10, 0.035, 0.0 } -- Velocidades 1-3 iguais ao SPOT; velocidades 4-5 preservadas

---Diplomacy
NDefines.NDiplomacy.DIPLOMACY_HOURS_BETWEEN_REQUESTS = 96 -- FPS Booster: reduz avaliações diplomáticas da IA
NDefines.NDiplomacy.GUARANTEE_COST = 12
NDefines.NDiplomacy.PEACE_SCORE_PER_PASS = 2.0
NDefines.NDiplomacy.TRUCE_PERIOD_AFTER_KICKING_FROM_FACTION = 0
NDefines.NDiplomacy.NUM_DAYS_TO_ENABLE_KICKING_NEW_MEMBERS_OF_FACTION = 0
NDefines.NDiplomacy.NUM_DAYS_TO_ENABLE_REINVITE_KICKED_NATIONS = 0
NDefines.NDiplomacy.FRONT_IS_DANGEROUS = 0
NDefines.NDiplomacy.LICENSE_ACCEPTANCE_SAME_FACTION = 30

--Navy
NDefines.NNavy.CONVOY_LOSS_HISTORY_TIMEOUT_MONTHS = 1
NDefines.NNavy.NAVAL_COMBAT_RESULT_TIMEOUT_YEARS = 0.1
NDefines.NNavy.NAVAL_ACCIDENTS_DAYS_TO_LIVE = 30

--Country
NDefines.NCountry.EVENT_PROCESS_OFFSET = 40 --20; FPS Booster corrigido de NGame para NCountry
NDefines.NCountry.INTERPOLATED_FRONT_STEPS_SHORT = 1					-- Performance optimization
NDefines.NCountry.COUNTRY_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game
NDefines.NCountry.ARMY_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game
NDefines.NCountry.NAVY_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game
NDefines.NCountry.AIR_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game
NDefines.NCountry.INDUSTRY_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game
NDefines.NCountry.PROVINCE_SCORE_MULTIPLIER = 0 --score modifier that shows at end of game

---AI
NDefines.NMilitary.GENERATE_AI_DIV_COMMAND_HISTORY_ENTRIES = false
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_TEMPLATE = 30
NDefines.NAI.REMOVE_OBSOLETE_TEMPLATE_DAYS = 90
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_DOCTRINE = 90
NDefines.NAI.RESEARCH_DAYS_BETWEEN_WEIGHT_UPDATE = 20
NDefines.NAI.REFIT_SHIP_RELUCTANCE = 90
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_EQUIPMENT = 30
NDefines.NAI.UPGRADE_DIVISION_RELUCTANCE = 14
NDefines.NAI.AI_OBJECTIVE_DEFAULT_TARGET_RECALC_DAYS = 7
NDefines.NAI.STRIKE_FORCE_TARGET_RECALC_DAYS = 7
NDefines.NRaids.MAX_STATE_TARGETS_TO_EVALUATE_PER_HOUR = 20
NDefines.NAI.EQUIPMENT_MARKET_BASE_MARKET_RATIO = 0.35
NDefines.NAI.DIPLOMACY_ACCEPT_ATTACHE_BASE = 100
NDefines.NAI.DIPLOMACY_ACCEPT_ATTACHE_OPINION_TRASHHOLD = 0
NDefines.NAI.DIPLOMACY_ACCEPT_ATTACHE_OPINION_PENALTY = 0
NDefines.NAI.GIVE_STATE_CONTROL_MIN_CONTROLLED = 0
NDefines.NAI.GIVE_STATE_CONTROL_MIN_CONTROL_DIFF = 0
NDefines.NAI.DIPLOMATIC_ACTION_RANDOM_FACTOR = 0.0
NDefines.NAI.AI_UPDATE_ROLES_FREQUENCY_HOURS = 112 -- vanilla 48; perfil rapido ja usado no pacote TFR 1.19