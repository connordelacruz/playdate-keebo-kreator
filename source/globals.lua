local pd <const> = playdate
-- ================================================================================
-- Constants
-- ================================================================================
-- --------------------------------------------------------------------------------
-- Shorthand for screen dimensions
-- --------------------------------------------------------------------------------
SCREEN_WIDTH = pd.display.getWidth()
SCREEN_HEIGHT = pd.display.getHeight()
SCREEN_CENTER_X = SCREEN_WIDTH / 2
SCREEN_CENTER_Y = SCREEN_HEIGHT / 2

-- --------------------------------------------------------------------------------
-- Collisions
-- --------------------------------------------------------------------------------
-- Tag names
local kTagNames <const> = {
    -- Define collision tags here
}
-- Generate tag values from above names
local function generateTags()
    local tags = {}
    for i=1,#kTagNames do
        tags[kTagNames[i]] = i
    end
    return tags
end
-- Tags
TAGS = generateTags()

-- --------------------------------------------------------------------------------
-- Events
-- --------------------------------------------------------------------------------

-- If using events, define constants for event names here
EVENT_TYPES = {}

-- --------------------------------------------------------------------------------
-- Z-Index Values
-- --------------------------------------------------------------------------------
Z_INDEX = {
    -- Keebo
    KEEBO_EYES  = 1200,
    KEEBO_MOUTH = 1100,
    KEEBO_HEAD  = 1000,
    KEEBO_FEET  =  900,
    KEEBO_HAT   =  900,
}