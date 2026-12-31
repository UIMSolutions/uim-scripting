module uim.scripting;

public {
  import uim.scripting.classes;
  import uim.scripting.interfaces;
  import uim.scripting.helpers;
  import uim.scripting.mixins;
}

unittest {
    auto first = new DSimpleBindings;
    IBindings values = first;
    auto item = new Object;
    assert(values.put("item", item) is null);
    assert(values.put("item", null) is item);
    assert(values.containsKey("item") && values.get("item") is null);
    values.putAll(["item": item, "other": item]);
    assert(values.remove("item") is item);
    assert(!values.containsKey("item") && values.get("item") is null);
    assert(values.remove("item") is null);
    assert(values.get("other") is item);
    assert(!(new DSimpleBindings).containsKey("other"));
    class StubFactory : IScriptEngineFactory {
        override IScriptEngine scriptEngine() { return null; }
    }
    auto manager = new DScriptEngineManager;
    auto factory = new StubFactory;
    assert(manager.lookup("demo") is null);
    manager.register("demo", factory);
    assert(manager.lookup("demo") is factory);
    assert(ScriptReader("example").read() == "example");
    static assert(is(typeof(IScriptEngine.init.eval("example", values)) == Object));
}
