module uim.scripting.mixins.reader;

string readerThis(string callName, string className = null) {
    return "this() {}";
}

template ReaderThis(string callName, string className = null) {
    enum ReaderThis = readerThis(callName, className);
}

string readerCalls(string callName, string className = null) {
    auto typeName = className.length ? className : "D" ~ callName;
    return "auto " ~ callName ~ "() { return new " ~ typeName ~ "(); }";
}

template ReaderCalls(string callName, string className = null) {
    enum ReaderCalls = readerCalls(callName, className);
}

version (unittest) {
    private class ReaderBase { this() {} }
    private class DExampleReader : ReaderBase {
        mixin(ReaderThis!"ExampleReader");
    }
    mixin(ReaderCalls!"ExampleReader");

    private class PlainReader { mixin(ReaderThis!"PlainReader"); }

    unittest {
        assert(new PlainReader() !is null);
        assert(ExampleReader() !is null);
    }
}
