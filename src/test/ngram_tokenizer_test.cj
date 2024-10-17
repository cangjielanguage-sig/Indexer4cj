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
class NgramTokenizerTest {
    @TestCase
    public func tokenizingFirst_test() {
        var tokenizer = NgramTokenizer(2)
        var actual = tokenizer.tokenizing("hello")

        @Assert(actual.get(0),"he")
        @Assert(actual.get(1),"el")
        @Assert(actual.get(2),"ll")
        @Assert(actual.get(3),"lo")
    }
    @TestCase
    public func tokenizingSecond_test() {
        var tokenizer = NgramTokenizer(3)
        var actual = tokenizer.tokenizing("hello world")

        @Assert(actual.get(0),"hel")
        @Assert(actual.get(1),"ell")
        @Assert(actual.get(2),"llo")
        @Assert(actual.get(3),"wor")
        @Assert(actual.get(4),"orl")
        @Assert(actual.get(5),"rld")
    }
}
