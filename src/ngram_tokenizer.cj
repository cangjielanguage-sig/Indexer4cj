package indexer4cj

import std.collection.*
import std.core.*
import std.regex.*

public class NgramTokenizer <: Tokenizer {
    private static let SPLIT_REGEX: String = "\\w+"

    public NgramTokenizer(private let n: Int64) {}

    public func tokenizing(str: String): ArrayList<String> {
        let splits = ArrayList<String>()
        let ans = Regex(SPLIT_REGEX).matcher(str)
        while (true) {
            let matchData = ans.find()
            match (matchData) {
                case Some(md) => splits.appendAll(this.generateNgram(md.matchStr()))
                case None => break
            }
        }
        return splits
    }

    private func generateNgram(str: String): ArrayList<String> {
        var ngram: ArrayList<String> = ArrayList<String>()
        for (i in 0..(str.size - n + 1)) {
            ngram.append(str[Range<Int64>(i, i + n, 1, true, true, false)])
        }
        return ngram
    }
}
