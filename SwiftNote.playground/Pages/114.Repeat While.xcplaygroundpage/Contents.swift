// 【ChaoCode】 Swift 基礎篇 14：While Loop 實作作業
//
//
// 1. 請用 while loop 寫出整數「次方」的計算方法。

func 次方計算(_ base: Int, power: Int) -> Int {
    // base 表示底數；power 表是指數。例如：3 的 5 次方中，3 是底數、5 是指數。
    switch power {
        case 0:
            return 1
        case ..<0:
            return 0
        default:
            // 👇 請從這邊開始編輯，編輯範圍到「return result」那行之前，在這範圍中間你想加幾行都可以。
            var result = 1 // ⚠️ 最後請記得把你的運算結果存至這個變數中，你可以修改初始的「0」，但請勿更改變數名稱。
            var a:Int = 1
            while a == power {
                result = result * base
                a += 1
            }
            return result // ⚠️ 請勿刪除這行。
    }
}

作業檢查(次方計算)


// 2. 請設計一個剪刀石頭布的遊戲，獲勝條件是三戰兩勝，平手不算。每一回合都需要印出猜拳狀況，最後印出最後的獲勝者、經過的局數和最終比數。
// 💡 提示：你可以從 Array 中取得 randomElement，也可以從正整數中取得 randomElement。
let moves = ["✊", "✌️", "✋"]

print("兩方都出 ？，平手。")
print("？ VS ？，這局由玩家Ｏ獲勝。")
print("經過 ？ 次猜拳，最後的贏家是「玩家Ｏ」，比數為 ？：？。")
