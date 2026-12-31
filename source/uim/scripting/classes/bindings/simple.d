module uim.scripting.classes.bindings.simple;

import uim.scripting.interfaces.bindings : IBindings;

final class DSimpleBindings : IBindings {
    private Object[string] values;

    override bool containsKey(string key) {
        return (key in values) !is null;
    }

    override Object get(string key) {
        return values.get(key, null);
    }

    override Object put(string name, Object value) {
        auto previous = get(name);
        values[name] = value;
        return previous;
    }

    override void putAll(Object[string] entries) {
        foreach (key, value; entries)
            values[key] = value;
    }

    override Object remove(string key) {
        auto previous = get(key);
        values.remove(key);
        return previous;
    }
}
