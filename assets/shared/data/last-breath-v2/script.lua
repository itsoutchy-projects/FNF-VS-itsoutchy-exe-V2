local tweenDur = 0.6;

function bg(outIn)
    if outIn == 0 then
        doTweenAlpha("groundTweenLow", "ground", 0, tweenDur);
        doTweenAlpha("lightsTweenLow", "sprite1", 0, tweenDur);
    else
        doTweenAlpha("groundTweenHigh", "ground", 1, tweenDur);
        doTweenAlpha("lightsTweenHigh", "sprite1", 1, tweenDur);
    end
end

function onStepHit()
    if curStep == 384 then
        bg(0);
    end
    if curStep == 640 then
        bg(1);
    end
end