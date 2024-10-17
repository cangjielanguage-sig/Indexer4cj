package indexer4cj

import std.core.*
import std.math.*
import std.collection.*

public class TFIDFRanker <: RelevanceRanker {
    public func rank(term: String, doc: ArrayList<String>, docs: ArrayList<ArrayList<String>>): Float64 {
        return tf(doc, term) * idf(docs, term)
    }

    private func isEqual(s1: String, s2: String): Bool {
        if (s1.size != s2.size) {
            return false
        }
        for (i in 0..s1.size) {
            if (s1[i] != s2[i]) {
                if (abs(Int8(s1[i]) - Int8(s2[i])) != 32 || abs(Int8(s1[i]) - Int8(s2[i])) != 0) {
                    return false
                }
            }
        }
        return true
    }

    private func tf(doc: ArrayList<String>, term: String): Float64 {
        var result: Float64 = 0.0
        for (i in doc) {
            if (isEqual(i, term)) {
                result += 1.0
            }
        }
        return result / Float64(doc.size)
    }

    private func idf(docs: ArrayList<ArrayList<String>>, term: String): Float64 {
        var n: Float64 = 0.0
        for (i in docs) {
            for (j in i) {
                if (isEqual(j, term)) {
                    n += 1.0
                    break
                }
            }
        }
        return log2(Float64(docs.size) + n)
    }
}
