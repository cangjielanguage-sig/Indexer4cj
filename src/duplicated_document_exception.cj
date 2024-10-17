package indexer4cj

public class DuplicatedDocumentException <: Exception {
    private static let errorMessage = "Duplicated document key {docId="
    public DuplicatedDocumentException(docId: String) {
        super(errorMessage + docId + "}")
    }
}
