package indexer4cj.test

import indexer4cj.*

import std.core.*
import std.math.*
import std.collection.*
import std.unittest.*
import std.fs.*
import std.unittest.mock.*
import std.unittest.testmacro.*
import std.unittest.mock.mockmacro.*

@Test
public class IndexerTest {
    private let filePath: String = "./index.test"

    private var documents = ArrayList<ExampleDocument>(
        [
            ExampleDocument("doc1", "First Document", "Lorem Lorem Lorem Lorem Lorem"),
            ExampleDocument("doc2", "Second Document", "Lorem is hello java python"),
            ExampleDocument("doc3", "Third Document", "Lorem ipsum dolor"),
            ExampleDocument("doc4", "Forth Document", "Lorem")
        ]
    )

    private var integerDocuments = ArrayList<IntegerDocument>(
        [
            IntegerDocument(1, "First Document"),
            IntegerDocument(2, "Second Document"),
            IntegerDocument(3, "Third Document"),
            IntegerDocument(4, "Forth Document")
        ]
    )

    @TestCase
    public func addDocument_test() {
        let index = Indexer()
        @Assert(index.add(WrongDocument()),false)
    }

    @TestCase
    public func bm25Ranker_test() {
        let index = Indexer()
        for (document in this.documents) {
            index.add(document)
        }

        index.build()

        let query: String = "First"
        let result = index.search(query)

        @Assert(result.size,1)
        @Assert(result.get(0).getOrThrow().getDocId().toString(),"doc1")

        let query2: String = "Lorem ipsum"
        let result2 = index.search(query2)

        @Assert(result2.size,4)
        @Assert(result2.get(0).getOrThrow().getDocId().toString(),"doc3")
        @Assert(result2.get(1).getOrThrow().getDocId().toString(),"doc1")
        @Assert(result2.get(2).getOrThrow().getDocId().toString(),"doc4")
        @Assert(result2.get(3).getOrThrow().getDocId().toString(),"doc2")
    }

    @TestCase
    public func tfidfRanker_test() {
        let index = Indexer(TFIDFRanker())
        for (document in this.documents) {
            index.add(document)
        }

        index.build()

        let query: String = "First"
        let result = index.search(query)

        @Assert(result.size,1)
        @Assert(result.get(0).getOrThrow().getDocId().toString(),"doc1")

        let query2: String = "Lorem ipsum"
        let result2 = index.search(query2)

        @Assert(result2.size,4)
        @Assert(result2.get(0).getOrThrow().getDocId().toString(),"doc1")
        @Assert(result2.get(1).getOrThrow().getDocId().toString(),"doc3")
        @Assert(result2.get(2).getOrThrow().getDocId().toString(),"doc4")
        @Assert(result2.get(3).getOrThrow().getDocId().toString(),"doc2")
    }

    @TestCase
    public func addDuplicatedDocumentException_test() {
        let index = Indexer()
        index.add(this.documents.get(0).getOrThrow())
        @ExpectThrows[DuplicatedDocumentException](index.add(this.documents.get(0).getOrThrow()))
    }

    @TestCase
    public func allowDuplicatedDocumentException_test() {
        let index = Indexer()
        index.add(this.documents.get(0).getOrThrow(), allowOverwrite: true)
        index.add(this.documents.get(0).getOrThrow(), allowOverwrite: true)

        index.build()

        let results = index.search("First")

        @Assert(results.size,1)
        @Assert(results.get(0).getOrThrow().getDocId().toString(),"doc1")
    }

    @TestCase
    public func isSave_test() {
        let index = Indexer()
        for (document in this.documents) {
            index.add(document)
        }

        index.build()

        @Assert(index.isSave(this.filePath),true)

        @Assert(File.exists(this.filePath),true)

        @Assert(index.isLoad(this.filePath),true)

        let query: String = "First"
        let result = index.search(query)

        @Assert(result.size,1)
        @Assert(result.get(0).getOrThrow().getDocId().toString(),"doc1")

        let query2: String = "Lorem ipsum"
        let result2 = index.search(query2)

        @Assert(result2.size,4)
        @Assert(result2.get(0).getOrThrow().getDocId().toString(),"doc3")
        @Assert(result2.get(1).getOrThrow().getDocId().toString(),"doc1")
        @Assert(result2.get(2).getOrThrow().getDocId().toString(),"doc4")
        @Assert(result2.get(3).getOrThrow().getDocId().toString(),"doc2")

        let result3 = index.search(query2, topK: 2)
        @Assert(result3.size,2)
        @Assert(result3.get(0).getOrThrow().getDocId().toString(),"doc3")
        @Assert(result3.get(1).getOrThrow().getDocId().toString(),"doc1")
    }

    @TestCase
    public func integerDocument_test() {
        let index: Indexer = Indexer()
        for (document in this.integerDocuments) {
            index.add(document)
        }

        index.build()

        let query: String = "First"
        let result = index.search(query)

        @Assert(result.size,1)
        @Assert(result.get(0).getOrThrow().getDocId().toString(),"1")
    }

    @AfterAll
    public func removeFile() {
        if (File.exists(this.filePath)) {
            File.delete(this.filePath)
        }
    }
}
