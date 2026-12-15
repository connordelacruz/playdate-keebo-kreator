local pd <const> = playdate
local gfx <const> = pd.graphics

class('KreatorScene', {
    name = 'kreator-scene',
}).extends('Scene')


function KreatorScene:init()
    -- TODO: DEBUG
    local img = gfx.image.new('images/test/face-test-64.png')
    self.faceTest64 = gfx.sprite.new(img)
    self.faceTest64:moveTo(SCREEN_CENTER_X, SCREEN_CENTER_Y)
    self.faceTest64:add()
end
