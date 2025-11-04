// 【ChaoCode】 Swift 基礎篇 16：Dictionary 實作作業參考答案
//
// 1. 這一題是練習 Dictionary 基本操作，請跟著以下步驟完成。
//
// 1️⃣ 建立一個空的翻譯機 Dictionary 變數，Key 和 Value 都是 String。
var 翻譯機 = [String: String]()

// 2️⃣ 下面 Array 裡的 Tuple 第一個位置是全為小寫的英文，第二個位置是對應的中文翻譯。請透過迴圈把這些資料都放進翻譯機裡，用英文當作 Key，中文當作 Value。
let 翻譯 = [("and", "和"), ("is", "是"), ("taiwan", "台灣"), ("love", "愛"), ("i", "我"), ("hotpot", "火鍋"), ("awesome", "牛")]
for (英文, 中文) in 翻譯 {
    翻譯機[英文] = 中文
}

// 3️⃣ 透過翻譯機印出 Taiwan 的中文。
let taiwan = 翻譯機["Taiwan".lowercased()]!
print("Taiwan 的中文是「\(taiwan)」")

// 4️⃣ 把 awesome 的翻譯改成棒棒。
翻譯機["awesome"] = "棒棒"

// 5️⃣ 透過翻譯機翻譯「I love hotpot」並印出中文。
// 💡 你會需要使用 String 中 「.split(separator:)」這個方法。
let sentence   = "Hotpot is awesome and I love hotpot"
let words      = sentence.split(separator: " ")
var translated = ""
for word in words {
    translated += 翻譯機[word.lowercased()]!
}
print("\(sentence) 的中文是「\(translated)」")



// 2. 請透過奧斯卡入圍名單資料，計算每部電影總共入圍幾個獎項，最後印出入圍最多獎項的電影以及「沙丘」入圍幾個獎項。
// 💡 找出入圍最多獎項這點其實有一個 .sorted 方法可以使用，但因為我們還沒有學過 closure，所以請先用迴圈的方式找哦。

let 奧斯卡入圍名單 = 取得奧斯卡入圍名單()

var counter = [String: Int]()
for movieList in 奧斯卡入圍名單.values {
    for movie in movieList {
        counter[movie, default: 0] += 1
    }
}

var 入圍最多獎項 = counter.first!
for movie in counter {
    if movie.value > 入圍最多獎項.value {
        入圍最多獎項 = movie
    }
}


print("📣 入圍最多獎項的電影是「\(入圍最多獎項.key)」")
print("🏜 沙丘入圍了 \(counter["沙丘"]!) 個獎項")
