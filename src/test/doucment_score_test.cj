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
class DocmentScoreTest {
    @TestCase
    func compareTo_test() {
        var score = SearchResult("doc1", 2.0)
        var score2 = SearchResult("doc2", 1.0)
        @Assert(score.compareTo(score2),1)
    }

    @TestCase
    func toString_test() {
        var score = SearchResult("doc1", 2.0)
        @Assert(score.toString(),"DocumentScore{docId=doc1, score=2.000000}")
    }
}
