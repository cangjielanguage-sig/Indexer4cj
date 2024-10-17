package indexer4cj

import std.core.*
import std.collection.*

public class DocumentMeta <: ToString {
    public DocumentMeta(private let docId: ToString, private let tokenizedWords: ArrayList<String>) {}

    public func getDocId(): ToString {
        return this.docId
    }

    public func getTokenizedWords(): ArrayList<String> {
        return this.tokenizedWords
    }

    public func toString(): String {
        return "DocumentMeta{docId=${this.docId.toString()}, tokenizedWords=${this.tokenizedWords.toString()}}"
    }
}
