// 【ChaoCode】 Swift 基礎篇 19B：Closure 實作作業參考答案
//
// ⚠️ 請在不使用 Loop 語法的情況完成這次的每一項作業。
//
// 1. 請計算持有股票的總資產價值，計算方式為單股價格 * 持有股數。
typealias 股票 = (name: String, 單股價格: Double, 持有股數: Int)
let 持有股票: [股票] = [("台積電", 575.5, 1000), ("長榮航", 36.425, 7820), ("中鋼", 39.55, 5500), ("台泥", 47.95, 13600), ("元大台灣50", 135.15, 8000)]

let 總資產 = 持有股票.reduce(0) { $0 + ($1.單股價格 * Double($1.持有股數)) }
print("💰 股票總資產價值為 \(總資產) 元")


// 2. 請透過 getTeamRecords() 取得 NBA 球隊資料，並回答以下問題。
//    * getTeamRecords() 的回傳值是一個 [Team]，Team 是 (隊伍名: String, 勝場數: Int, 敗場數: Int, 分區: String) 的別稱。

func getWinRate(_ team: Team) -> Double {
    Double(team.勝場數) / (Double(team.勝場數) + Double(team.敗場數))
}

let teams = getTeamRecords()

// a. 請使用 .reduce 找出東區勝率最高的球隊。

let winner = teams.reduce(Team("", 0, 0, "")) {
    if ($1.分區 != "東區") { return $0 }
    return getWinRate($0) > getWinRate($1) ? $0 : $1
}

print("🏆 東區勝率最高的隊伍是：\(winner.隊伍名)")


// b. 請使用 .contains 找出東區和西區個別是否有勝率低於 25%（含）的隊伍。

let eastResult = teams.contains { $0.分區 == "東區" && getWinRate($0) < 0.25 } ? "有" : "沒有"
let westResult = teams.contains { $0.分區 == "西區" && getWinRate($0) < 0.25 } ? "有" : "沒有"
print("🏀 東區和西區個別是否有勝率低於 25% 的隊伍？  東區\(eastResult)，西區\(westResult)")

// c. 請整理出一個「只有勝率至少有 60% 的隊伍」的 Array，Array 裡面的每筆資料是「隊伍名稱和勝率的 Tuple」，並將 Array 照勝率從高到低排序後印出。
// * 請把勝率 * 100 並轉成 Int，例如 0.52398 應轉為 52。

print("💪 勝率 60 % 以上（含）的隊伍")
let winningTeams = teams.map { ($0.隊伍名, Int(getWinRate($0) * 100)) }
    .filter { $0.1 >= 60 }
    .sorted { $0.1 > $1.1 }
print(winningTeams)
