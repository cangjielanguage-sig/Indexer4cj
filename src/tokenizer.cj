package indexer4cj

import std.collection.*
import std.core.*

public interface Tokenizer <: Any {
    func tokenizing(str: String): ArrayList<String>
}
