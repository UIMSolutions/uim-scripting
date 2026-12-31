module uim.scripting.mixins.reader;

string readerThis(string callName, string className = null) {

    return "
      this() {
        super();
      }
    "; 
}

template ReaderCalls(string callName, string className = null) {
    enum ReaderCalls = readerCalls(callName, className);
}
