// 【ChaoCode】 Swift 中級 1：Struct 實作作業參考答案

struct 手機: Equatable {
    let 用戶姓名: String
    let 電話號碼: String
    private(set) var 收件箱: [String] = []
    
    // 啟動
    init(_ 用戶姓名: String, 號碼: String) {
        self.用戶姓名 = 用戶姓名
        電話號碼 = 號碼
    }
    
    init(_ 用戶姓名: String) {
        self.用戶姓名 = 用戶姓名
        電話號碼 = Self.隨機號碼()
    }
    
    // 方法
    mutating func 收到訊息(_ 訊息: String) {
        收件箱.append(訊息)
    }
    
    mutating func 轉移訊息(from 手機: 手機) {
        收件箱 = 手機.收件箱 + 收件箱
    }
    
    // 靜態方法
    static func 隨機號碼() -> String {
        "09" + Int.random(in: 10000000...99999999).description
    }
    
    // Equatable
    static func ==(lhs: Self, rhs: Self) -> Bool {
        lhs.電話號碼 == rhs.電話號碼
    }
}

// 👇 你可以 uncomment 下面這行，嘗試檢查手機的收件箱是否能從外部更新，設定正確的話應該會顯示紅字報錯「Cannot assign to property: '收件箱' setter is inaccessible」。
// 手機("Test").收件箱 = []


// 👇 請勿修改下方 Code，你應該在上面建立好 struct 讓以下 Code 能順利執行。

var 我的號碼 = 手機("Jane", 號碼: "0912345678")
我的號碼.收到訊息("寶貝：在幹麻")
我的號碼.收到訊息("媽媽：早安")

var 隨機新號碼 = 手機("Jane")
隨機新號碼.收到訊息("系統通知：您的號碼已開啟所有服務。")
隨機新號碼.轉移訊息(from: 我的號碼)
print("\(隨機新號碼.用戶姓名) 的新號碼：\(隨機新號碼.電話號碼)")
print(隨機新號碼.收件箱)

print("隨機號碼 \(手機.隨機號碼())")
let 我的號碼測試 = 手機("Amy", 號碼: "0912345678")
print("結果應為 true：\(我的號碼 == 我的號碼測試)")
