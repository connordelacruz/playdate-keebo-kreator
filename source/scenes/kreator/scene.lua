local pd <const> = playdate
local gfx <const> = pd.graphics

class('KreatorScene', {
    name = 'kreator-scene',
}).extends('Scene')


-- TODO: make dynamic: add a menu to cycle thru parts and update sprites

function KreatorScene:init()
    -- Load keebo parts tables
    self.headsTable = gfx.imagetable.new('images/parts/heads')
    self.eyesTable = gfx.imagetable.new('images/parts/eyes')
    self.mouthsTable = gfx.imagetable.new('images/parts/mouths')
    self.feetTable = gfx.imagetable.new('images/parts/feet')
    self.hatsTable = gfx.imagetable.new('images/parts/hats')

    -- Randomize indexes for starting parts
    self:randomizePartsIndexes()
    -- Initialize parts sprite objects
    self.headSprite = gfx.sprite.new(self.headsTable[self.headIndex])
    self.eyesSprite = gfx.sprite.new(self.eyesTable[self.eyesIndex])
    self.mouthSprite = gfx.sprite.new(self.mouthsTable[self.mouthIndex])
    self.rightFootSprite = gfx.sprite.new(self.feetTable[self.footIndex])
    -- NOTE: left foot created below as a copy of right foot sprite (after setting common properties)
    self.hatSprite = gfx.sprite.new(self.hatsTable[self.hatIndex])

    -- Position sprites and add them

    -- Head at center of screen
    self.headSprite:setZIndex(Z_INDEX.KEEBO_HEAD)
    self.headSprite:moveTo(SCREEN_CENTER_X, SCREEN_CENTER_Y)
    self.headSprite:add()
    -- Eyes positioned above center of head
    self.eyesSprite:setZIndex(Z_INDEX.KEEBO_EYES)
    self.eyesSprite:setCenter(0.5, 1.0)
    -- TODO: +/- 1 px for head mouth? Need to ensure it's within the 40x40 center rect
    self.eyesSprite:moveTo(self.headSprite:getPosition())
    self.eyesSprite:add()
    -- Mouth positioned below center of head
    self.mouthSprite:setZIndex(Z_INDEX.KEEBO_MOUTH)
    self.mouthSprite:setCenter(0.5, 0)
    -- TODO: +/- 1 px for head mouth? Need to ensure it's within the 40x40 center rect
    self.mouthSprite:moveTo(self.headSprite:getPosition())
    self.mouthSprite:add()
    -- Feet positioned below head, top 16px are expected to overflow behind head to "connect legs"
    self.rightFootSprite:setZIndex(Z_INDEX.KEEBO_FEET)
    -- Get bottom of head y coordinates
    -- TODO: when merging these all into one object, position of all parts should be updated relative to head
    local headBottomEdgeY = self.headSprite.y + (self.headSprite.height // 2)
    -- Space between legs
    local marginBetweenFeet = 6
    -- Flip right foot to create left foot image
    self.leftFootSprite = self.rightFootSprite:copy()
    self.leftFootSprite:setImageFlip(gfx.kImageFlippedX)
    -- Position feet starting at 0.5 down the image vertically, on the side that faces the center of the head
    self.leftFootSprite:setCenter(1.0, 0.5)
    self.rightFootSprite:setCenter(0, 0.5)
    -- Place below head with margin in between feet
    self.leftFootSprite:moveTo(self.headSprite.x - (marginBetweenFeet // 2), headBottomEdgeY)
    self.rightFootSprite:moveTo(self.headSprite.x + (marginBetweenFeet // 2), headBottomEdgeY)
    self.leftFootSprite:add()
    self.rightFootSprite:add()
    -- Hat Positioned on top of head, with 16px overflow on the bottom that will go behind the head sprite
    self.hatSprite:setZIndex(Z_INDEX.KEEBO_HAT)
    local headTopEdgeY = self.headSprite.y - (self.headSprite.height // 2)
    self.hatSprite:moveTo(self.headSprite.x, headTopEdgeY)
    self.hatSprite:add()
end


function KreatorScene:update()
    -- Randomize parts on A press
    if pd.buttonJustPressed(pd.kButtonA) then
        self:randomizePartsIndexes()
        self:updatePartsSprites()
    end
end

-- --------------------------------------------------------------------------------
-- Helpers
-- --------------------------------------------------------------------------------


-- Randomize parts indexes
function KreatorScene:randomizePartsIndexes()
    self.headIndex = math.random(#self.headsTable)
    self.eyesIndex = math.random(#self.eyesTable)
    self.mouthIndex = math.random(#self.mouthsTable)
    self.footIndex = math.random(#self.feetTable)
    self.hatIndex = math.random(#self.hatsTable)
end


-- Set parts sprite images based on parts indexes
function KreatorScene:updatePartsSprites()
    self.headSprite:setImage(self.headsTable[self.headIndex])
    self.eyesSprite:setImage(self.eyesTable[self.eyesIndex])
    self.mouthSprite:setImage(self.mouthsTable[self.mouthIndex])
    self.rightFootSprite:setImage(self.feetTable[self.footIndex])
    self.leftFootSprite:setImage(self.feetTable[self.footIndex])
    self.leftFootSprite:setImageFlip(gfx.kImageFlippedX)
    self.hatSprite:setImage(self.hatsTable[self.hatIndex])
end