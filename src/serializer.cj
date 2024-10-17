package indexer4cj

import std.io.*
import std.fs.*
import std.collection.*
import serialization.serialization.*
import encoding.json.*

public class Serializer {
    public func serializing(filePath: String, t: DataModel): Unit {
        if (!File.exists(filePath)) {
            File.create(filePath)
        }
        let file = File(filePath, Open(false, true))
        try {
            file.write(t.toJson().toJsonString().toArray())
        } catch (e: Exception) {
            throw FSException("Can't write")
        } finally {
            file.close()
        }
    }
    public func deSerializing(filePath: String): DataModel {
        if (!File.exists(filePath)) {
            throw FSException("Not find the file")
        } else {
            try {
                let temp = File.readFrom(filePath)
                return DataModel.fromJson(JsonValue.fromStr(String.fromUtf8(temp)))
            } catch (e: FSException) {
                throw FSException("Empty file")
            }
        }
    }
}
