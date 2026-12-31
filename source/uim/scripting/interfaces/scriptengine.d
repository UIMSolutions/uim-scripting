module uim.scripting.interfaces.scriptengine;

import uim.scripting.interfaces.bindings : IBindings;
import uim.scripting.classes.readers.reader : DScriptReader;
import uim.scripting.interfaces.context : IScriptContext;
import uim.scripting.interfaces.factory : IScriptEngineFactory;

interface IScriptEngine {
    // Returns an uninitialized IBindings.
    IBindings createBindings();

    // Same as eval(string) except that the source of the script is provided as a DScriptReader
    Object eval(DScriptReader reader);

    // Same as eval(string, IBindings) except that the source of the script is provided as a DScriptReader.
    Object eval(DScriptReader reader, IBindings n);

    // Same as eval(string, IScriptContext) where the source of the script is read from a DScriptReader.
    Object eval(DScriptReader reader, IScriptContext context);

    // Executes the specified script.
    Object eval(string script);

    // Executes the script using the IBindings argument as the ENGINE_SCOPE IBindings of the ScriptEngine during the script execution.
    Object eval(string script, IBindings n);

    // Causes the immediate execution of the script whose source is the string passed as the first argument.
    Object eval(string script, IScriptContext context);

    // Retrieves a value set in the state of this engine.
    Object get(string key);

    // Returns a scope of named values.
    IBindings getBindings(int scopeId);

    // Returns the default IScriptContext of the ScriptEngine whose IBindings, DScriptReader and Writers are used for script executions when no IScriptContext is specified.
    IScriptContext getContext();

    // Returns a IScriptEngineFactory for the class to which this ScriptEngine belongs.
    IScriptEngineFactory getFactory();

    // Set a named value for this engine.
    void put(string key, Object value);

    // Sets a scope of named values to be used by scripts.
    void setBindings(IBindings bindings, int scopeId);

    // Sets the default IScriptContext of the ScriptEngine whose IBindings, DScriptReader and Writers are used for script executions when no IScriptContext is specified.
    void setContext(IScriptContext context);
}
