package indexer4cj

import std.collection.*
import std.core.*
import std.regex.*

public class RegexTokenizer <: Tokenizer {
    public RegexTokenizer(private let regex: String) {}

    public func tokenizing(str: String): ArrayList<String> {
        let ans = Regex(regex).matcher(str)
        var splits = ArrayList<String>()
        while (true) {
            let matchData = ans.find()
            match (matchData) {
                case Some(md) => splits.append(md.matchStr())
                case None => break
            }
        }
        return splits
    }
}
