function onEvent(event, value1, value2, strumTime)
    if event == "Hide Background" then
        if not luaSpriteExists("blackBG") then
            makeLuaSprite("blackBG", nil, 0, 0);
            makeGraphic("blackBG", 1920, 1080, "000000");
            setProperty("blackBG.alpha", 0);
            addLuaSprite("blackBG", false);
            doTweenAlpha("FadeBlackOn", "blackBG", 1, 0.2);
        else
            doTweenAlpha("FadeBlackOff", "blackBG", 0, 0.2);
        end
    end
end

function onTweenCompleted(tag, vars)
    if tag == "FadeBlackOff" then
        removeLuaSprite("blackBG");
    end
end