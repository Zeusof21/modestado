-- Manaura: loads after every other defines file.

-- Map borders back to vanilla look. ef_optimization/cm_graphics made state and strategic-region
-- borders thick and dark, which shows the old country borders inside conquered/annexed land.
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_STATE = 5.0
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_STRATEGIC_REGIONS = 150.0
NDefines.NGraphics.GRADIENT_BORDERS_OUTLINE_CUTOFF_STRATEGIC_REGIONS = 0.98
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_COUNTRY_LOW = 5.0
NDefines.NGraphics.GRADIENT_BORDERS_COUNTRY_CENTER_THICKNESS = 2.0
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_SUPPLY_AREA_B = 20.0
NDefines.NGraphics.BORDER_WIDTH = 1.5

-- Multiplayer sync back to vanilla. ef_optimization raised these to 225/250, so the host
-- could run ~10 days ahead of the other players before slowing down or pausing.
NDefines.NGame.LAG_DAYS_FOR_LOWER_SPEED = 10
NDefines.NGame.LAG_DAYS_FOR_PAUSE = 25
