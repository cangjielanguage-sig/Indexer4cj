package indexer4cj

import std.core.*
import std.collection.*

public interface RelevanceRanker {
    func rank(term: String, doc: ArrayList<String>, docs: ArrayList<ArrayList<String>>): Float64
}
