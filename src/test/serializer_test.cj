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
public class SerializerTest {
    private let filePath = "./test.ser"

    @TestCase
    func serializer_test() {
        var serializer = Serializer()
        var testStr = "Hello Grace"
        serializer.serializing(filePath, testStr.serialize())
        var des = String.deserialize(serializer.deSerializing(filePath))
        @Assert(des,testStr)
    }
    
    @AfterAll
    func removeFile() {
        if (File.exists(filePath)) {
            File.delete(filePath)
        }
    }
}
