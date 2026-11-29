package states;

import flixel.FlxState;

import ModSpecificPrefs.mainFont;

class CompletedMainStoryState extends MusicBeatState {
    var textywexy:FlxText;

    override function create() {
        super.create();

        textywexy = new FlxText(0, 0, FlxG.width, "Thanks for completing the main story!\nYou have unlocked some new erect remixes in freeplay!\nEnjoy :)\n\nPress ENTER to continue");
        textywexy.setFormat(Paths.font(mainFont), 32, FlxColor.WHITE, CENTER);
		textywexy.scrollFactor.set();
		textywexy.screenCenter(Y);
		textywexy.alpha = 0.0;
		add(textywexy);

        FlxTween.tween(textywexy, { alpha: 1.0 }, 0.6, { ease: FlxEase.sineIn });
    }

    override function update(elapsed:Float) {
        if (controls.ACCEPT) {
            FlxTween.tween(textywexy, {alpha: 0}, 1, {
					ease: FlxEase.sineOut,
					onComplete: function (twn:FlxTween) {
						//FlxG.state.persistentUpdate = true;
						MusicBeatState.switchState(new MainMenuState());
					}
			});
        }
        super.update(elapsed);
    }
}