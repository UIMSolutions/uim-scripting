module uim.scripting.interfaces.bindings;

interface IBindings {
    bool containsKey(string key);
    Object get(string key);
    /// Return the previous value, or null for a missing key.
    Object put(string name, Object value);
    void putAll(Object[string] entries);
    Object remove(string key);
}
