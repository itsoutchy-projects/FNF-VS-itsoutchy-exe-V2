function onCreate()
    makeAnimatedLuaSprite("cutscene", "last breath cutscene", 0, 0);
    addAnimationByPrefix("cutscene", "cutscene", "cutscene", 12, false);
end

function onStepHit()
    if curStep == 128 then
        setObjectCamera("cutscene", "hud");
        addLuaSprite("cutscene");
        screenCenter("cutscene", "xy");
        playAnim("cutscene", "cutscene");
    end
    if curStep == 249 then
        doTweenAlpha("cutsceneEnd", "cutscene", 0, 1);
    end
end

function onTweenCompleted(tag, vars)
    if tag == "cutsceneEnd" then
        removeLuaSprite("cutscene");
    end
end