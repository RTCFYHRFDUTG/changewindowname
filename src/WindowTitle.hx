package;

import openfl.Lib;
import lime.ui.Window;

/**
 * Simple library for changing the window title at runtime.
 */
class WindowTitle {
    /**
     * Sets the game window title.
     * @param title The new window name to display.
     */
    public static function setTitle(title:String):Void {
        #if desktop
        var window:Window = Lib.current.stage.window;
        if (window != null) {
            window.title = title;
        }
        #end
    }

    /**
     * Gets the current window title.
     */
    public static function getTitle():String {
        #if desktop
        var window:Window = Lib.current.stage.window;
        return window != null ? window.title : "";
        #else
        return "";
        #end
    }
}
