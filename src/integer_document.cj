package indexer4cj

import std.reflect.TypeInfo

@Document
public class IntegerDocument {
    @DocumentId
    public let docId: Int64
    @DocumentField
    public let field: String

    public init(docId: Int64, field: String) {
        this.docId = docId
        this.field = field
    }

    public func getDocId() {
        return this.docId
    }

    public func getField() {
        return this.field
    }
}
