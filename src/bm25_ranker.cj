package indexer4cj

import std.core.*
import std.math.*
import std.collection.*

public class BM25Ranker <: RelevanceRanker {
    private static let DFAULT_K1: Float64 = 1.2
    private static let DEFAULT_B: Float64 = 0.75

    private var k1: Float64 = 0.0
    private var b: Float64 = 0.0

    public init() {
        k1 = DFAULT_K1
        b = DEFAULT_B
    }

    public init(k1: Float64, b: Float64) {
        if (k1 < 0.0) {
            throw IllegalArgumentException("k1 must be positive")
        }
        if (b < 0.0 || b > 1.0) {
            throw IllegalArgumentException("b needs to be between 0 and 1")
        }

        this.k1 = k1
        this.b = b
    }

    public func rank(term: String, doc: ArrayList<String>, docs: ArrayList<ArrayList<String>>): Float64 {
        let freq: Float64 = this.termFrequency(doc, term)
        let idf: Float64 = this.idf(docs, term)
        let docSize: Int64 = doc.size
        let avgDocSize: Float64 = this.calculateAvgDocSize(docs)

        return this.score(freq, idf, docSize, avgDocSize)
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

    private func termFrequency(doc: ArrayList<String>, term: String): Float64 {
        var result: Float64 = 0.0
        for (i in doc) {
            if (isEqual(i, term)) {
                result += 1.0
            }
        }
        return result
    }

    private func idf(docs: ArrayList<ArrayList<String>>, term: String): Float64 {
        var n: Float64 = 0.0
        for (i in docs) {
            for (j in i) {
                if (isEqual(j, term)) {
                    n += 1.0
                    break;
                }
            }
        }
        return log2(Float64(1) + (Float64(docs.size) - n + 0.5) / (n + 0.5))
    }

    private func score(freq: Float64, idf: Float64, docSize: Int64, avgDocSize: Float64): Float64 {
        if (freq <= 0.0) {
            return 0.0
        }
        let tf: Float64 = freq * (this.k1 + 1.0) / (freq + this.k1 * (Float64(1) - this.b + (this.b * Float64(docSize) /
            avgDocSize)))
        return tf * idf
    }

    private func calculateAvgDocSize(docs: ArrayList<ArrayList<String>>): Float64 {
        var amountOfSize: Float64 = 0.0
        for (i in docs) {
            amountOfSize += Float64(i.size)
        }
        return amountOfSize / Float64(docs.size)
    }
}
