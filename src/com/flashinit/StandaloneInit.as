package com.flashinit {
	import com.giveawaytool.MainGameTools;
	import com.giveawaytool.ui.UI_Menu;
	import com.lachhh.lachhhengine.VersionInfo;

	import flash.display.Sprite;

	/**
	 * Same as ReleaseInit, but goes straight to the menu.
	 * ReleaseInit first checks lachhhtools.com for updates, and that server is no longer maintained.
	 */
	public class StandaloneInit extends Sprite {
		public function StandaloneInit() {
			VersionInfo.isDebug = false;
			var m:MainGameTools = new MainGameTools();
			stage.addChild(m);
			m.init();
			new UI_Menu();
		}
	}
}
