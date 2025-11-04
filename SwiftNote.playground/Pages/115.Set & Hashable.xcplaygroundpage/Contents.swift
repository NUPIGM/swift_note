// 【ChaoCode】 Swift 基礎篇 15：Set 實作作業
//
//
// 1. 以下是一個班級的模擬考的結果，請印出全班人數、兩科都 Pass 的有幾人以及他們的名字。
//英文 Pass："菲尼克斯", "安東尼", "伊恩", "羅恩", "約翰", "黛西", "格理芬", "凱登", "麥可", "傑克森", "約瑟夫", "艾斯", "諾亞", "約拿", "埃利奧特", "凱勒", "雅莉安娜", "凱特"
//數學 Pass："潔西卡", "諾亞", "雅莉森", "凱特", "黛西", "伊恩", "賈斯丁", "艾米", "羅恩", "以賽亞", "達克斯", "伊萊賈", "雅莉安娜", "約翰", "昆恩"
//都沒 Pass 的有："戴蒙", "雷蒙", "艾莉克西雅", "菲碧"
let english = Set(["菲尼克斯", "安東尼", "伊恩", "羅恩", "約翰", "黛西", "格理芬", "凱登", "麥可", "傑克森", "約瑟夫", "艾斯", "諾亞", "約拿", "埃利奧特", "凱勒", "雅莉安娜", "凱特"])
let math  = Set(["潔西卡", "諾亞", "雅莉森", "凱特", "黛西", "伊恩", "賈斯丁", "艾米", "羅恩", "以賽亞", "達克斯", "伊萊賈", "雅莉安娜", "約翰", "昆恩"])
let noPass = Set(["戴蒙", "雷蒙", "艾莉克西雅", "菲碧"])
let all = english.union(math).union(noPass) // 联集
let twoPass = english.intersection(math) // 交集
print("全班一共有 \(all.count) 人")
print("兩科都 Pass 的有 \(twoPass.count) 人，他們是：\(twoPass.joined(separator: "丶"))")


// 2. 請寫一個簡單版的狼人殺遊戲。12 個人被分為狼人隊伍和村民隊伍，每天早上會從全部的人中隨機流放一人，而晚上會從村民中隨機送走一人。重複這個流程直到其中一個隊伍內所有人都離開，剩餘還有人的那一隊獲勝。最後請印出花了多少天、哪一個隊伍獲勝以及倖存者姓名。
// * 第一天是從晚上開始，接著就是第二天白天。
// * 如果白天只剩下一個村民和一個狼人，則狼人獲勝。
var 狼人們: Set<String> = ["妙麗","天狼星","榮恩","石內卜"]
var 村民們: Set<String> = ["跩哥","哈利","多比","佛地魔","金妮","鄧不利多","露娜","海格"]
var day = 1
var isNight = true
var winner:String

while !(狼人們.isEmpty || 村民們.isEmpty) {
    if isNight{
        var target = 村民們.randomElement()!
        村民們.remove(target)
        print("夜晚狼人行動，送走「\(target)」。")
    }else{
        let targets = 村民們.union(狼人們)
        let 一村民對一狼人 = targets.count == 2
        
        var unkonw = 一村民對一狼人 ? 村民們.first! : targets.randomElement()!
        狼人們.remove(unkonw)
        村民們.remove(unkonw)
        print("白天大家投票決定，流放「\(unkonw)」。")
        day += 1
    }
    isNight.toggle()
}
winner = 狼人們.isEmpty ? "村民" : "狼人"
let alive = 狼人們.union(村民們)
print("🗓 經過了 \(day) 天，\(winner)獲勝了。")
print("🎉 倖存者：\(alive.joined())", separator: "丶")
