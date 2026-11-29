local heartBeat = false;

function onCreate()
    makeAnimatedLuaSprite("iceHeart", "ice heart", 0, 0, "aseprite");
    setObjectCamera("iceHeart", "hud");
    scaleObject("iceHeart", 0.7, 0.7);
    addAnimationByPrefix("iceHeart", "beat", "beat", 10, false);
end

function onStepHit()
    if curStep == 1280 then
        addLuaSprite("iceHeart");
        screenCenter("iceHeart", "xy");
        setProperty("iceHeart.alpha", 0.7);
        heartBeat = true;
    end
end

function onBeatHit()
    if heartBeat == true then
        playAnim("iceHeart", "beat", true);
    end
end