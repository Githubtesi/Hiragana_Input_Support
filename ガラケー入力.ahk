#Requires AutoHotkey v2.0

; --- 設定 ---
TapTimeout := 600 ; 連打とみなす時間（ミリ秒）

; --- 状態管理変数 ---
Global LastKey := ""
Global TapCount := 0

; --- キー割り当て (NumLock OFF時) ---
; 7,8,9
NumpadHome::  ProcessToggle(["あ", "い", "う", "え", "お", "ぁ", "ぃ", "ぅ", "ぇ", "ぉ"], "NumpadHome")
NumpadUp::    ProcessToggle(["か", "き", "く", "け", "こ", "が", "ぎ", "ぐ", "げ", "ご"], "NumpadUp")
NumpadPgUp::  ProcessToggle(["さ", "し", "す", "せ", "そ", "ざ", "じ", "ず", "ぜ", "ぞ"], "NumpadPgUp")

; 4,5,6
NumpadLeft::  ProcessToggle(["た", "ち", "つ", "て", "と", "だ", "ぢ", "づ", "で", "ど", "っ"], "NumpadLeft")
NumpadClear:: ProcessToggle(["な", "に", "ぬ", "ね", "の"], "NumpadClear")
NumpadRight:: ProcessToggle(["は", "ひ", "ふ", "へ", "ほ", "ば", "び", "ぶ", "べ", "ぼ", "ぱ", "ぴ", "ぷ", "ぺ", "ぽ"], "NumpadRight")

; 1,2,3
NumpadEnd::   ProcessToggle(["ま", "み", "む", "め", "も"], "NumpadEnd")
NumpadDown::  ProcessToggle(["や", "ゆ", "よ", "ゃ", "ゅ", "ょ"], "NumpadDown")
NumpadPgDn::  ProcessToggle(["ら", "り", "る", "れ", "ろ"], "NumpadPgDn")

; 0, . (ドット/デリート)
NumpadIns::   ProcessToggle(["わ", "を", "ん", "ー"], "NumpadIns")
NumpadDel::   ProcessToggle(["、", "。", "！", "？", " ", "　"], "NumpadDel")

; --- 共通処理ロジック ---
ProcessToggle(Chars, KeyName)
{
    Global LastKey, TapCount, TapTimeout
    
    ; 前回のキーと同じ、かつ時間内であれば連打
    if (A_PriorHotkey == KeyName && A_TimeSincePriorHotkey < TapTimeout) {
        Send("{BackSpace}")
        TapCount := Mod(TapCount, Chars.Length) + 1
    } else {
        TapCount := 1
    }
    
    Send(Chars[TapCount])
    LastKey := KeyName
}