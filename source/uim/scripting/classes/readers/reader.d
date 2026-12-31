module uim.scripting.classes.readers.reader;

class DScriptReader {
    private string source;

    this(string source = null) {
        this.source = source;
    }

    string read() const { return source; }
}

auto ScriptReader(string source = null) {
    return new DScriptReader(source);
}
