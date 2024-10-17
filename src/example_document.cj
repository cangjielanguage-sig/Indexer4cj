package indexer4cj

import std.reflect.TypeInfo

@Document
public class ExampleDocument {
    @DocumentId
    public let id: String
    @DocumentField
    public let title: String
    @DocumentField
    public let contents: String

    public init(id: String, title: String, contents: String) {
        this.contents = contents
        this.id = id
        this.title = title
    }
}
