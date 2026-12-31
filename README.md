# uim-scripting

Standalone D interfaces for host applications and scripting adapters. The
package provides an in-memory binding map, a string reader and a registry
for explicitly supplied factories. An application must supply its own
language implementation for evaluation. This package provides no sandbox.

```d
import uim.scripting;

auto bindings = new DSimpleBindings;
auto value = new Object;
bindings.put("item", value);
assert(bindings.get("item") is value);
assert(bindings.remove("item") is value);
```

Bindings belong to one instance. Use `containsKey` to distinguish a stored
null from a missing key. Registering a factory under an existing name
replaces that registration.

## Migration from the draft

Use the DUB name `uim-scripting` in place of `uim-myname`. Import
`uim.scripting` directly. Declare any dependencies on `uim.core` or
`uim.oop` separately. The former placeholder methods on `DScriptEngine`
are now abstract. Implement `IScriptEngine` for evaluation and
`IScriptEngineFactory` for creation. Context methods use `scopeId`,
`IBindings`, `DScriptReader` and `IScriptWriter`.

Run `dub build --skip-registry=all` and `dub test --skip-registry=all`
with DMD or LDC. The library has no external package dependencies.
