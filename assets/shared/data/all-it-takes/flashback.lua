local flashbackplaying = false;

function kill(tag)
    runHaxeCode(tag + ".kill();");
end

function revive(tag)
    runHaxeCode(tag + ".revive();");
end

function onCreate()
    precacheImage("death flashback");

    makeAnimatedLuaSprite("flashback", "death flashback", 0, 0);
    addAnimationByPrefix("flashback", "flashback", "flashback", 24, false);
    screenCenter("flashback", "xy");
    --setObjectCamera("flashback", "hud");
    addLuaSprite("flashback");
    setObjectOrder("flashback", 0); -- PLEASE tell me this works PLEASEEEEEE
    -- FUCKING YESSSSSSSSSSSSS FINALLY OMFG YESSSSSSS
    playAnim("flashback", "flashback");
    --setProperty("flashback.alpha", 0);
end

function onStepHit()
    if curStep == 592 then
        --setProperty("flashback.alpha", 1);
        setObjectCamera("flashback", "hud");
        setObjectOrder("flashback", 0);
        playAnim("flashback", "flashback", true);
        flashbackplaying = true;
        --triggerEvent("HUD", "1"); -- nvm you're still singing here lmao
    end
end

function onUpdate(elapsed)
    if flashbackplaying then
        if getProperty('flashback.animation.curAnim.finished') then
            doTweenAlpha("flashbackOut", "flashback", 0, 0.4);
            --triggerEvent("HUD", "0");
            flashbackplaying = false;
        end
    end
end

function onTweenCompleted(tag, vars)
    if tag == "flashbackOut" then
        removeLuaSprite("flashback");
    end
end