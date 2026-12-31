module uim.scripting.interfaces.context;

import uim.scripting.interfaces.bindings : IBindings;
import uim.scripting.classes.readers.reader : DScriptReader;
import uim.scripting.classes.writers.writer : IScriptWriter;

interface IScriptContext {
    // Retrieves the value of the attribute with the given name in the scope occurring earliest in the search order.
    Object getAttribute(string name);

    // Gets the value of an attribute in a given scope.
    Object getAttribute(string name, int scopeId);

    // Get the lowest scope in which an attribute is defined.
    int getAttributesScope(string name);

    // Gets the IBindings associated with the given scope in this IScriptContext.
    IBindings getBindings(int scopeId);

    // Returns the IScriptWriter used to display error output.
    IScriptWriter getErrorWriter();

    // Returns a DScriptReader to be used by the script to read input.
    DScriptReader getReader();

    // Returns immutable List of all the valid values for scope in the IScriptContext.
    immutable(int)[] getScopes();

    // Returns the IScriptWriter for scripts to use when displaying output.
    IScriptWriter getWriter();

    // Remove an attribute in a given scope.
    Object removeAttribute(string name, int scopeId);

    // Sets the value of an attribute in a given scope.
    void setAttribute(string name, Object value, int scopeId);

    // Associates a IBindings instance with a particular scope in this IScriptContext.
    void setBindings(IBindings bindings, int scopeId);

    // Sets the IScriptWriter used to display error output.
    void setErrorWriter(IScriptWriter writer);

    // Sets the DScriptReader for scripts to read input .
    void setReader(DScriptReader reader);

    // Sets the IScriptWriter for scripts to use when displaying output.
    void setWriter(IScriptWriter writer);
}
