package flixel;

class FlxTypedBasic<T> {
    public var parent:Null<T> = null;

    public var components:Map<String, T> = [];
    public var members:Array<T> = [];

	public function new() {}

    public function update(elapsed:Float) {}
    
    public function addChild(basic:T) {
        members.push(basic);
    }

    public function removeChild(basic:T) {
        members.remove(basic);
    }
    
    public function addComponent(id:String, basic:T) {
        components.set(id, basic);
        addChild(basic);
    }
    
    public function hasComponent(id:String):Bool {
        return components.exists(id);
    }
    
    public function getComponent(id:String):T {
        return components.get(id);
    }

    public function removeComponent(id:String, basic:T) {
        components.remove(id);
        removeChild(basic);
    }

    public function destroy() {}
    
    @:deprecated("Use FlxTypedBasic.addChild instead!") public function add(b) addChild(b);
    @:deprecated("Use FlxTypedBasic.removeChild instead!") public function remove(b) removeChild(b);
}