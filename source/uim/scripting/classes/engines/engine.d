module uim.scripting.classes.engines.engine;

import uim.scripting.interfaces.factory : IScriptEngineFactory;
import uim.scripting.interfaces.scriptengine : IScriptEngine;

/// Metadata and code formatting are supplied by the language adapter.
abstract class DScriptEngine : IScriptEngineFactory {
    abstract string engineName();
    abstract string engineVersion();
    abstract immutable(string)[] extensions();
    abstract string languageName();
    abstract string languageVersion();
    abstract string methodCallSyntax(string obj, string method, string[] args...);
    abstract immutable(string)[] mimeTypes();
    abstract immutable(string)[] names();
    abstract string outputStatement(string toDisplay);
    abstract Object parameter(string key);
    abstract string program(string[] statements...);
    abstract override IScriptEngine scriptEngine();
}
