package indexer4cj.test

import indexer4cj.*

import std.core.*
import std.math.*
import std.collection.*
import std.unittest.*
import std.unittest.mock.*
import std.unittest.testmacro.*
import std.unittest.mock.mockmacro.*


@Test
class BM25RankerTest {
    @TestCase
    public func constructorExceptionK1_test() {
        @ExpectThrows[IllegalArgumentException](BM25Ranker(-1.0, 0.7))
    }
    @TestCase
    public func constructorExceptionB_test() {
        @ExpectThrows[IllegalArgumentException](BM25Ranker(3.0, 2.0))
    }
}
