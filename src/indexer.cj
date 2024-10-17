package indexer4cj

import std.collection.*
import std.io.*
import serialization.serialization.*
import std.math.*
import std.sort.*

public class Indexer {
    private var index = HashMap<String, HashMap<String, Float64>>()
    private var documents = HashMap<String, DocumentMeta>()

    private var extractor: DocumentExtractor

    private var tokenizer: Tokenizer

    private var ranker: RelevanceRanker

    private var serializer: Serializer = Serializer()

    public init() {
        this.ranker = BM25Ranker()
        this.tokenizer = RegexTokenizer("\\w+")
        this.extractor = DocumentExtractor(this.tokenizer)
    }

    public init(ranker: RelevanceRanker) {
        this.ranker = ranker
        this.tokenizer = RegexTokenizer("\\w+")
        this.extractor = DocumentExtractor(this.tokenizer)
    }

    public init(tokenizer: Tokenizer) {
        this.ranker = BM25Ranker()
        this.tokenizer = tokenizer
        this.extractor = DocumentExtractor(this.tokenizer)
    }

    public init(ranker: RelevanceRanker, tokenizer: Tokenizer) {
        this.ranker = ranker
        this.tokenizer = tokenizer
        this.extractor = DocumentExtractor(this.tokenizer)
    }

    public func build(): Unit {
        var docs: ArrayList<ArrayList<String>> = this.convertDocumentsToStringList()

        for (docId in this.documents.keys()) {
            let doc = this.documents.get(docId).getOrThrow()

            for (word in doc.getTokenizedWords()) {
                var scores = this.index.get(word)
                var sc = HashMap<String, Float64>()
                if (!scores.isNone()) {
                    sc = scores.getOrThrow()
                }

                var score: Float64 = 0.0
                if (sc.contains(docId)) {
                    score = sc.get(docId).getOrThrow()
                }
                score += this.ranker.rank(word, doc.getTokenizedWords(), docs)
                sc.put(docId, score)
                this.index.put(word, sc)
            }
        }
    }

    public func add(doc: Object, allowOverwrite!: Bool = false): Bool {
        if (!this.extractor.isDocument(doc)) {
            return false
        }

        var meta: DocumentMeta
        try {
            meta = this.extractor.extractDocumentMeta(doc)
        } catch (e: UndefinedDoucmentIdException) {
            return false
        }

        if (!allowOverwrite && this.documents.contains(meta.getDocId().toString())) {
            throw DuplicatedDocumentException(meta.getDocId().toString())
        }

        this.documents.put(meta.getDocId().toString(), meta)
        return true
    }

    public func isSave(fileName: String): Bool {
        if (this.index.isEmpty()) {
            throw Exception("Have nothing in your lib")
        }
        try {
            this.serializer.serializing(fileName, index.serialize())
        } catch (e: Exception) {
            return false
        }
        return true
    }

    public func isLoad(fileName: String): Bool {
        try {
            this.index = HashMap<String, HashMap<String, Float64>>.deserialize(this.serializer.deSerializing(fileName))
        } catch (e: Exception) {
            return false
        }
        if (this.index.isEmpty()) {
            throw Exception("Have nothing in your lib")
        }
        return true
    }

    public func search(query: String, topK!: Int64 = 100): ArrayList<SearchResult> {
        let queries = this.tokenizer.tokenizing(query)
        var results = HashMap<String, Float64>()
        for (q in queries) {
            if (this.index.contains(q)) {
                var scores = this.index.get(q).getOrThrow()
                for (docId in scores.keys()) {
                    var score = 0.0
                    if (results.contains(docId)) {
                        score = results.get(docId).getOrThrow()
                    }
                    score += scores.get(docId).getOrThrow()
                    results.put(docId, score)
                }
            }
        }

        let arr = results.toArray()
        arr.sortBy(stable: true) {
            rht: (String, Float64), lht: (String, Float64) =>
            if (rht[1] > lht[1]) {
                return Ordering.LT
            }
            if (rht[1] < lht[1]) {
                return Ordering.GT
            }
            return Ordering.EQ
        }
        var ans = ArrayList<SearchResult>()
        var num = topK
        if (num > arr.size) {
            num = arr.size
        }
        for (i in 0..num) {
            ans.append(SearchResult(arr[i][0], arr[i][1]))
        }
        return ans
    }

    private func convertDocumentsToStringList(): ArrayList<ArrayList<String>> {
        var docs = ArrayList<ArrayList<String>>(0) {
            _ => ArrayList<String>()
        }
        for (i in this.documents.keys()) {
            docs.append(this.documents.get(i).getOrThrow().getTokenizedWords())
        }
        return docs
    }
}
