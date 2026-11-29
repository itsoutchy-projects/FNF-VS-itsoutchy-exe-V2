local shaderName = "glitch";

function onCreatePost()
    makeLuaSprite("glitch");
    makeGraphic("glitchShaderImage");
    setSpriteShader("glitchShaderImage", "glitch");
    callOnLuas("doneGlitch");
end

function onUpdate(elapsed)
    setShaderFloat("glitch", "iTime", elapsed);
end