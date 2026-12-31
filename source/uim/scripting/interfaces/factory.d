module uim.scripting.interfaces.factory;

import uim.scripting.interfaces.scriptengine : IScriptEngine;

interface IScriptEngineFactory {
    IScriptEngine scriptEngine();
}
