module uim.scripting.classes.engines.manager;

import uim.scripting.interfaces.factory : IScriptEngineFactory;

class DScriptEngineManager {
    private IScriptEngineFactory[string] factories;

    void register(string name, IScriptEngineFactory factory) {
        import std.exception : enforce;
        enforce(name.length && factory !is null, "Expected a name and a factory");
        factories[name] = factory;
    }

    IScriptEngineFactory lookup(string name) {
        return factories.get(name, null);
    }
}

alias DScriptEnginemanager = DScriptEngineManager;
