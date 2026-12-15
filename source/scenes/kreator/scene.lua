local pd <const> = playdate
local gfx <const> = pd.graphics

class('KreatorScene', {
    name = 'kreator-scene',
}).extends('Scene')


function KreatorScene:init()
    -- Load keebo parts tables
    self.headsTable = gfx.imagetable.new('images/parts/heads')
    self.eyesTable = gfx.imagetable.new('images/parts/eyes')
    self.mouthsTable = gfx.imagetable.new('images/parts/mouths')
    -- Randomize indexes for starting parts
    self.headIndex = math.random(#self.headsTable)
    self.eyesIndex = math.random(#self.eyesTable)
    self.mouthIndex = math.random(#self.mouthsTable)
    -- Initialize parts sprite objects
    self.headSprite = gfx.sprite.new(self.headsTable[self.headIndex])
    self.eyesSprite = gfx.sprite.new(self.eyesTable[self.eyesIndex])
    self.mouthSprite = gfx.sprite.new(self.mouthsTable[self.mouthIndex])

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
end

-- TODO: sprite objects with z-indexes for head, eyes, mouth, image set based on part indexes
-- TODO: make dynamic: add a menu to cycle thru parts and update sprites