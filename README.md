<div align="center">
<h1>indexer4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.55.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="doc/readme_image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

**indexer4j的Cangjie实现，基于仓颉语言实现的简单全文索引和搜索库**

**实现自: [indexer4j](https://github.com/haeungun/indexer4j)**

### 1.1 项目特性
1.支持使用 TF-IDF、BM25 两种评分机制。

2.支持使用 Regex、N-gram 分词器(tokenizer)。

3.使用简单易懂的字段注解进行索引。

### 1.2 项目计划
1.2024年9月发布0.1.0版本

## <img alt="" src="doc/readme_image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── cjpm.toml
|
└── src
	└── test                  #测试代码
    	├── bm25_ranker_test.cj
        ├── document_extractor_test.cj
        ├── doucment_score_test.cj
        ├── example_document.cj
        ├── indexer_test.cj
        ├── integer_document.cj
        ├── ngram_indexer_test.cj
        ├── ngram_tokenizer_test.cj
        ├── regex_tokenizer_test.cj
        ├── serializer_test.cj
        └── wrong_document.cj
    ├── bm25_ranker.cj        #核心代码
    ├── document.cj
    ├── document_extractor.cj
    ├── document_field.cj
    ├── document_id.cj
    ├── doucment_meta.cj
    ├── duplicated_document_exception.cj
    ├── indexer.cj
    ├── ngram_tokenizer.cj
    ├── regex_tokenizer.cj
    ├── relevance_ranker.cj
    ├── search_result.cj
    ├── serializer.cj
    ├── tfidf_ranker.cj
    ├── tokenizer.cj
    └──undefined_documentId_exception.cj
```

### 2.2 接口说明

| 名称                                                         | 用途                                                         |
| :----------------------------------------------------------- | :----------------------------------------------------------- |
| `public func rank(term: String, doc: ArrayList<String>, docs: ArrayList<ArrayList<String>>): Float64`    | 根据传入的关键词字符串集合来计算给定字符串转换变成的分数 |
| `public func extractDocumentMeta(doc: Object): DocumentMeta` | 将传入的对象类转化为Document类型 |
| `public func isDocument(doc: Object): Bool `                 | 判断是否为 Document 或其子类 |
| `public func getDocId(): ToString`         | 得到 Id |
| `public func getTokenizedWords(): ArrayList<String>`                  | 得到该 Document 的 tokens 关键词数组 |
| `public func toString(): String`        | 转为字符串 |
| `public func build(): Unit `             |  对该索引库进行重新构建   |
| `public func add(doc: Object, allowOverwrite!: Bool = false): Bool ` | 向索引库中以 Document 类型增加新的数据 |
| `public func isSave(fileName: String): Bool ` | 将索引库保存到指定路径的文件中  |
| `public func isLoad(fileName: String): Bool ` | 从指定路径的文件中读取索引库  |
| `public func search(query: String, topK!: Int64 = 100): ArrayList<SearchResult> ` | 在索引库中对传入的字符串进行查找匹配，并按得分递减的排列方式返回结果 |
| `public func tokenizing(str: String): ArrayList<String> ` | 将传入的字符串根据设置的正则表达式提取出关键词组  |
| `public func getScore(): Float64 ` | 得到该结果的分数  |
| `public func compareTo(s: SearchResult): Int64 ` | 对搜索结果进行比较大小  |
| `public func serializing(filePath: String, t: DataModel): Unit` | 进行序列化, 并存入指定路径的文件中  |
| `public func deSerializing(filePath: String): DataModel ` | 从指定路径的文件中进行反序列化提取  |


## <img alt="" src="./doc/readme_image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

```shell
cjpm build
```

### 3.2 功能示例
#### 3.2.0 示例用到的类
```cangjie
@Document
public class ExampleDocument {
    @DocumentId
    public let id: String
    @DocumentField
    public let title: String
    @DocumentField
    public let contents: String

    public init(id: String, title: String, contents: String) {
        this.contents = contents
        this.id = id
        this.title = title
    }
}
```
```cangjie
@Document
public class IntegerDocument {
    @DocumentId
    public let docId: Int64
    @DocumentField
    public let field: String

    public init(docId: Int64, field: String) {
        this.docId = docId
        this.field = field
    }

    public func getDocId() {
        return this.docId
    }

    public func getField() {
        return this.field
    }
}
```
```cangjie
public class SearchResult <: ToString {
    public SearchResult(private let docId: ToString, private let score: Float64) {}

    public func getDocId(): ToString {
        return this.docId
    }

    public func getScore(): Float64 {
        return this.score
    }

    public func compareTo(s: SearchResult): Int64 {
        if (this.score < s.getScore()) {
            return -1
        } else if (this.score > s.getScore()) {
            return 1
        } else {
            return 0
        }
    }

    public func toString(): String {
        return "DocumentScore{docId=${this.docId}, score=${this.score}}"
    }
}
```
#### 3.2.1 建立以字符串为id的库,采用BM25评分机制并进行查找

将原始数据先以 Document 类型存储在数组中；然后使用 BM25 进行内容评分，建立索引库；最后以 SearchResult数组形式保存搜索结。结果可以以字符串形式进行输出。

例如：output => [{docId="doc3", score="..."}, {docId="doc1", score="..."}, ...] 
```cangjie
main() {
    var documents = ArrayList<ExampleDocument>(
        [
            ExampleDocument("doc1", "First Document", "Lorem Lorem Lorem Lorem Lorem"),
            ExampleDocument("doc2", "Second Document", "Lorem is hello java python"),
            ExampleDocument("doc3", "Third Document", "Lorem ipsum dolor"),
            ExampleDocument("doc4", "Forth Document", "Lorem")
        ]
    )
    //以上为输入的数据
    let index = Indexer(BM25Ranker()) 
    for (document in documents) {
        index.add(document)
    }
    index.build()

    let query: String = "Lorem ipsum"   #查找关键词
    let result = index.search(query)    #查找的结果,返回值为 Arraylist<SearchResult>
    
}
```
#### 3.2.2 建立以字符串为id的库,采用TF-IDF评分机制并进行查找
将原始数据先以 Document 类型存储在数组中；然后使用TF-IDF 进行内容评分，建立索引库；最后以 SearchResult数组形式保存搜索结果。结果可以以字符串形式进行输出。

例如：output => [{docId="doc3", score="..."}, {docId="doc1", score="..."}, ...] 
```cangjie
main() {
    var documents = ArrayList<ExampleDocument>(
        [
            ExampleDocument("doc1", "First Document", "Lorem Lorem Lorem Lorem Lorem"),
            ExampleDocument("doc2", "Second Document", "Lorem is hello java python"),
            ExampleDocument("doc3", "Third Document", "Lorem ipsum dolor"),
            ExampleDocument("doc4", "Forth Document", "Lorem")
        ]
    )
    let index = Indexer(TFIDFRanker())
    for (document in documents) {
        index.add(document)
    }
    index.build()

    let query: String = "Lorem ipsum"   #查找关键词
    let result = index.search(query)    #查找的结果,返回值为 Arraylist<SearchResult>
    
}
```
#### 3.2.2 建立以数字为id的库并进行查找
将原始数据先以 Document 类型存储在数组中；然后使用TF-IDF 进行内容评分，建立索引库；最后以 SearchResult数组形式保存搜索结果。结果可以以字符串形式进行输出。

本用例允许用户的数据以Int64类型作为 Document 的 id，有利于用户输入数据

例如：output => [{docId="doc1", score="..."}]
```cangjie
main() {
    var integerDocuments = ArrayList<IntegerDocument>(
        [
            IntegerDocument(1, "First Document"),
            IntegerDocument(2, "Second Document"),
            IntegerDocument(3, "Third Document"),
            IntegerDocument(4, "Forth Document")
        ]
    )
    let index: Indexer = Indexer(BM25Ranker())
    for (document in integerDocuments) {
        index.add(document)
    }

    index.build()

    let query: String = "First"       #查找关键词
    let result = index.search(query)  #查找的结果,返回值为 Arraylist<SearchResult>

}
```
## <img alt="" src="./doc/readme_image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目是仓颉兴趣组 [一星级里程碑项目](https://gitcode.com/SIGCANGJIE/homepage/wiki/CompentencyModel.md)。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@tian_shen_tu](https://gitcode.com/tian_shen_tu)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode).