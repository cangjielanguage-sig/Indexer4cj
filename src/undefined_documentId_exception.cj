package indexer4cj

public class UndefinedDoucmentIdException <: Exception {
    private let errMsg: String = "Document must have a documentID field defined"

    public UndefinedDoucmentIdException() {
        super(errMsg)
    }
}
