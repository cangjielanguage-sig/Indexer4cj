package indexer4cj

import std.core.*
import std.reflect.*
import std.collection.*

public class DocumentExtractor {
    public DocumentExtractor(private let tokenizer: Tokenizer) {}

    public func extractDocumentMeta(doc: Object): DocumentMeta {
        let docId = this.extractDocumentId(doc)
        let fieldValues = this.extractDocumentFieldValues(doc)

        var tokenizedValues = ArrayList<String>()
        for (i in fieldValues) {
            let tokens = this.tokenizer.tokenizing(i)
            if (!tokens.isEmpty()) {
                tokenizedValues.appendAll(tokens)
            }
        }
        return DocumentMeta(docId.toString(), tokenizedValues)
    }

    public func isDocument(doc: Object): Bool {
        return !TypeInfo.of(doc).findAnnotation<Document>().isNone()
    }

    private func extractDocumentId(doc: Object): ToString {
        let fields = TypeInfo.of(doc).instanceVariables
        for (i in fields) {
            if (!i.findAnnotation<DocumentId>().isNone()) {
                if ((i.getValue(doc) as String).isNone()) {
                    return (i.getValue(doc) as Int64).getOrThrow()
                } else {
                    return (i.getValue(doc) as String).getOrThrow()
                }
            }
        }
        throw UndefinedDoucmentIdException()
    }

    private func extractDocumentFieldValues(doc: Object): ArrayList<String> {
        let fields = ClassTypeInfo.of(doc).instanceVariables
        var values = ArrayList<String>()
        if (!fields.isEmpty()) {
            for (i in fields) {
                if (!i.findAnnotation<DocumentField>().isNone()) {
                    values.append((i.getValue(doc) as String).getOrThrow())
                }
            }
        }
        return values
    }

}
