package com.lachhh.flash {
	import flash.desktop.NativeApplication;

	/**
	 * Reads versionNumber from the app descriptor.
	 * Replaces air.update.utils.VersionUtils, so the app no longer needs applicationupdater.swc.
	 */
	public class AppVersion {
		static public function getApplicationVersion():String {
			try {
				var xml:XML = NativeApplication.nativeApplication.applicationDescriptor;
				var ns:Namespace = xml.namespace();
				return String(xml.ns::versionNumber);
			} catch(e:Error) {
			}
			return "";
		}
	}
}
