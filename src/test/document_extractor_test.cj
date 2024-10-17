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
public class DocumentExtractorTest {
    let id: String = "docTest"
    let title: String = "Title test"
    let contents: String = "Contents test"
    var eDoc: ExampleDocument = ExampleDocument(this.id, this.title, this.contents)
    private var wDoc: WrongDocument = WrongDocument()
    private var tokenizer: Tokenizer = RegexTokenizer("\\w+")
    private var eExtractor: DocumentExtractor = DocumentExtractor(this.tokenizer)
    private var wExtractor: DocumentExtractor = DocumentExtractor(this.tokenizer)

    @TestCase
    public func extractorException_test() {
        @ExpectThrows[Exception](this.wExtractor.extractDocumentMeta(this.wDoc))
    }

    @TestCase
    public func extractDocumentMeta_test() {
        var actual = this.eExtractor.extractDocumentMeta(this.eDoc)

        @Assert(actual.getDocId().toString(),this.id)
        @Assert(actual.getTokenizedWords().size,4)
        @Assert(actual.getTokenizedWords().get(0).getOrThrow().toString(),"Title")
        @Assert(actual.getTokenizedWords().get(1).getOrThrow().toString(),"test")
        @Assert(actual.getTokenizedWords().get(2).getOrThrow().toString(),"Contents")
        @Assert(actual.getTokenizedWords().get(3).getOrThrow().toString(),"test")
    }
    @TestCase
    public func isDocument_test() {
        @Assert(this.eExtractor.isDocument(this.eDoc),true)
        @Assert(this.wExtractor.isDocument(this.wDoc),false)
    }
}
