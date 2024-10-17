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
class RegexTokenizerTest {
    @TestCase
    func tokenizing_test() {
        let tokenizer = RegexTokenizer("\\w+")
        let actual = tokenizer.tokenizing("test0 test1 test2")
        @Assert(actual.get(0),"test0")
        @Assert(actual.get(1),"test1")
        @Assert(actual.get(2),"test2")
    }
}
