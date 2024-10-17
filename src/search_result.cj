package indexer4cj

public class SearchResult <: ToString {
    public SearchResult(private let docId: ToString, private let score: Float64) {}

    public func getDocId(): ToString {
        return this.docId
    }

    public func getScore(): Float64 {
        return this.score
    }

    public func compareTo(s: SearchResult): Int64 {
        if (this.score < s.getScore()) {
            return -1
        } else if (this.score > s.getScore()) {
            return 1
        } else {
            return 0
        }
    }

    public func toString(): String {
        return "DocumentScore{docId=${this.docId}, score=${this.score}}"
    }
}
