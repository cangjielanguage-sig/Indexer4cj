package indexer4cj.test

import indexer4cj.*
import std.core.*
import std.math.*
import std.collection.*
import std.unittest.*
import std.unittest.mock.*
import std.unittest.testmacro.*
import std.unittest.mock.mockmacro.*
import serialization.serialization.*
import encoding.json.*
import std.fs.*


@Test
class NgramIndexerTest {
    private var documents = ArrayList<ExampleDocument>(
        [ExampleDocument("doc1", "First", "Lorem ipsum dolor sit amet"),
        ExampleDocument("doc2", "Second", "arcu convallis adipiscing"),
        ExampleDocument("doc3", "Third", "In ante donec egestas"),
        ExampleDocument("doc4", "Forth", "Tempor vel fringilla id")])

    @TestCase
    public func ngramSearch_test() {
        var tokenizer = NgramTokenizer(3)
        var index = Indexer(tokenizer)
        for (i in this.documents) {
            index.add(i)
        }
        index.build()

        var query = "First"
        var result = index.search(query)

        @Assert(result.size,1)
        @Assert(result.get(0).getOrThrow().getDocId().toString(),"doc1")

        var query2 = "Lorem"
        var result2 = index.search(query2)

        @Assert(result2.size,1)
        @Assert(result2.get(0).getOrThrow().getDocId().toString(),"doc1")

        var query3 = "convallis"
        var result3 = index.search(query3)

        @Assert(result3.size,1)
        @Assert(result3.get(0).getOrThrow().getDocId().toString(),"doc2")

        var query4 = "fringilla"
        var result4 = index.search(query4, topK: 1)

        @Assert(result4.get(0).getOrThrow().getDocId().toString(),"doc4")
    }
}
