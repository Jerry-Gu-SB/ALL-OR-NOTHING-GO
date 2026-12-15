; キャラクター『アカツキ』のコマンドファイルです。
; コマンドに関する設定は４部構成になっています。
;==============================================================================
; Win版専用パート
;==============================================================================
;------------------------------------------------------------------------------
; ここはWin版から（正確にはLinux版から）追加された要素の二つ。
; コマンド関連の初期設定を任意に指定出来るようになった(`?ω?′)
;
;『ボタンリマップ』はボタン配置変更用の項目。
; 定義パートでいちいち変更しなくても良いようになっちゃった。
; 面倒臭い人用かな！（????
;
;『デフォルト設定』では各[Command]で省略した場合の
; 入力受付時間と入力記憶時間を予め決めておく項目。
;
;
; この２項目は省略可能。
;------------------------------------------------------------------------------
;-| ボタンリマップ（ボタンコンフィグ）|---------------------------------------- 第１部

[Remap]
x = a      ;Ｘボタンの入力判定を実際に押すボタンに割り当てる。
y = b      ;Ｙボタン　　　　　　　　　〃
z = c      ;Ｚボタン　　　　　　　　　〃
a = x      ;Ａボタン　　　　　　　　　〃
b = y      ;Ｂボタン　　　　　　　　　〃
c = z      ;Ｃボタン　　　　　　　　　〃
s = s      ;スタートボタン　　　　　　〃

;------------------------------------------------------------------------------
; 例えば「本来Ｘボタンで出す弱パンチをＢボタンに変えたい場合」なら、
;
; x = b
;
; で簡単に出来る。使わないボタンを使っているボタンに割り当てる事も可能。
;------------------------------------------------------------------------------
;-| デフォルト設定 |----------------------------------------------------------- 第２部

[Defaults]
command.time = 20  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 4  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１～３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。

;============================================================================== 第３部
; コマンド定義パート（入力キーを設定する）
;==============================================================================
;------------------------------------------------------------------------------
; ここがキーとボタンの組み合わせで格闘ゲームにおける
;『入力コマンド』を直接設定?編集するパート。
;
; 一つずつコマンドに名前を付けて入力キーを組み合わせる単純な作業になるけど、
; 組み合わせが独特だから覚えるのは難易度が少し高い。
;
; 下記で「書式の決まり」と「組み合わせに必要なアルファベットと記号」を
; 全て説明しましょう。
;------------------------------------------------------------------------------
;■書式の決まり■
;
; [Command]         ：入力コマンドを１個定義する。
; name = "***"      ：コマンド名を決める。大文字と小文字も区別される。
; command = ###     ：実際に入力するキーを組み合わせる。詳細は後述。
; time = &&&        ：入力受付時間を設定（オプション）。
; buffer.time = @@@ ：入力記憶時間を設定（オプション）。
;
; 小ネタでも説明している通り、登録が可能な数は最大『１２８個』まで。
;
;
;※『必須コマンド名』と書いてるコマンドは、システム側で処理してます。
;　コマンド名を変えたり、消してはいけません。キーの変更は出来ます。
;------------------------------------------------------------------------------
;■必要なアルファベットと記号■
;
; 上記の「command = ###」の『###』に該当する部分で、
; 組み合わせるキーとボタンを設定しなければならない。
;
; ※設定したキーやボタンはM.U.G.E.Nのオプションモードにある
;  「キーコンフィグ」にて設定したキーなどに対応しています。
;
; ★方向キー★（全て必ず大文字で）
;
; 　B 　：「後方」にキーを入れる（ Backward ）
; 　D 　：「下方」にキーを入れる（ Downward ）
; 　F 　：「前方」にキーを入れる（ Forward ）
; 　U 　：「上方」にキーを入れる（ Upward ）
;
; 　DB　：「後ろ斜め下」にキーを入れる（「D」と「B」が同時に入力された事を認識）
; 　UB　：「後ろ斜め上」にキーを入れる（「U」と「B」が同時に入力された事を認識）
; 　DF　：「前斜め下」にキーを入れる（「D」と「F」が同時に入力された事を認識）
; 　UF　：「前斜め上」にキーを入れる（「U」と「F」が同時に入力された事を認識）
;
; ★ボタン★（全て必ず小文字で）
;
; 　a 　：「Ａボタン」を押す
; 　b 　：「Ｂボタン」を押す
; 　c 　：「Ｃボタン」を押す
; 　x 　：「Ｘボタン」を押す
; 　y 　：「Ｙボタン」を押す
; 　z 　：「Ｚボタン」を押す
; 　s 　：「スタートボタン」を押す
;
; ★記号★（入力効果を変化させる命令）
;
; 　/ 　：（スラッシュ）キーやボタンを「押しっぱなし」にしている事を認識する場合に追加する
;
; 　　（例）：　/b       = Ｂボタンを押したままにする
; 　　　　　　　/F       = 前キーを押したままにする
; 　　　　　　　/U,z     = 上キーを押したままＺボタンを入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　~ 　：（チルダ）キーやボタンが「離された時」を認識する場合に追加する
;
; 　　（例）：　~x       = Ｘボタンを離す
; 　　　　　　　~DF      =「前斜め下」のキーを離す
; 　　　　　　　~DB,F,c  =「後ろ斜め下」を離した後に前キー?Ｃボタンの順番に入力する
;
; 　　　　　　※「ボタンを離すまでの時間（溜め時間）」も設定する事が出来る
;
; 　　　　　　　~30x     = Ｘボタンを押したままにして、３０フレーム以上経ったら離す
; 　　　　　　　~50B,F,a = 後ろキーを５０フレームまで溜めて前キー?Ａボタンの順番に入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　$ 　：（ドル）方向キーの「複数の内どれかが入力されている事」を認識する場合に追加する
;
; 　　（例）：　$B       =「後方」「後ろ斜め下」「後ろ斜め上」のどれかが入力されている状態
; 　　　　　　　$UF      =「前」「上」「前斜め上」のどれかが入力されている状態
;
; 　　　　　　※この記号は「方向キー」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　+ 　：（プラス）ボタンを「同時押し」している事を認識する場合に追加する
;
; 　　（例）：　x+y      = ＸボタンとＹボタンを同時押しする
; 　　　　　　　a+b+c    = ＡボタンとＢボタンとＣボタンを同時押しする
;
; 　　　　　　※この記号は「ボタン」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　> 　：（グレーターザン）大なり（Win版で追加された記号）
; 　　　　　　　　　　　　「他のキーが入力されていない事を確認して、そのキーを押す」場合
;
; 　　（例）：　a,>~a    = Ａボタン以外が入力されていない状態でＡボタンを離す
; 　　　　　　　F,>~F,>F = 前キー以外が入力されていない状態で前キーを離し、
;　　　　　　　　　　　　　もう一度前キーを入力する
;
;-------------------------------------------------------------------------------
; ●これらの記号は全て組み合わせて使う事が出来る●
;
; 　　（例）：　~80$DB,DF,F,/a+y+c
; 　　　　　　　
; 　　　　　　「後方」「下」「後ろ斜め下」のどれかを８０フレームまで溜めて
; 　　　　　　「前斜め下」→「前」を入力した後、ＡとＹとＣを同時押ししたままにする
;

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;AI用
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Command]
name = "AI0"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0

[Command]
name = "AI1"
command = b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b
time = 0

[Command]
name = "AI2"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0

[Command]
name = "AI3"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0

[Command]
name = "AI4"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0

[Command]
name = "AI5"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI6"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0

[Command]
name = "AI7"
command = F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F
time = 0

[Command]
name = "AI8"
command = D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
time = 0

[Command]
name = "AI9"
command = B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B
time = 0

[Command]
name = "AI10"
command = U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U
time = 0

[Command]
name = "AI11"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0

[Command]
name = "AI12"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0

[Command]
name = "AI13"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0

[Command]
name = "AI14"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0

[Command]
name = "AI15"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI16"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0

[Command]
name = "AI17"
command = a,B,c,x,y,z,s,B,D,F,U,a,b,c,x,y,z,s,s
time = 0

[Command]
name = "AI18"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0

[Command]
name = "AI19"
command = b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b
time = 0

[Command]
name = "AI20"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0

[Command]
name = "AI21"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0

[Command]
name = "AI22"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0

[Command]
name = "AI23"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI24"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0

[Command]
name = "AI25"
command = F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F
time = 0

[Command]
name = "AI26"
command = D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
time = 0

[Command]
name = "AI27"
command = B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B
time = 0

[Command]
name = "AI28"
command = U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U
time = 0

[Command]
name = "AI29"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0

[Command]
name = "AI30"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0

[Command]
name = "AI31"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0

[Command]
name = "AI32"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0

[Command]
name = "AI33"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI34"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0

[Command]
name = "AI35"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI36"
command = z,z,z,z,z,z,a,a,a,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI37"
command = z,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,z,z,z
time = 0

[Command]
name = "AI38"
command = z,z,z,z,z,a,a,a,z,z,z,z,z,a,a,a,z,z,z
time = 0

[Command]
name = "AI39"
command = z,z,z,z,z,a,a,a,z,z,z,z,z,z,a,a,z,z,z
time = 0

[Command]
name = "AI40"
command = z,z,z,z,a,a,a,z,z,z,z,a,z,z,a,a,z,z,z
time = 0

[Command]
name = "AI41"
command = z,z,z,a,z,z,z,z,z,z,z,z,z,a,a,z,z,z,z
time = 0

[Command]
name = "AI42"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI43"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,a,a,z
time = 0

[Command]
name = "AI44"
command = z,z,a,a,a,a,z,z,z,z,z,z,z,z,z,a,a,a,z
time = 0

[Command]
name = "AI45"
command = z,z,z,z,z,z,a,a,z,z,z,z,z,a,a,a,a,z,z
time = 0

[Command]
name = "AI46"
command = z,z,z,z,z,z,z,z,a,a,a,a,a,a,z,z,z,z,z
time = 0

[Command]
name = "AI47"
command = z,z,z,a,a,a,a,z,z,z,z,z,z,z,z,z,z,z,z
time = 0

[Command]
name = "AI48"
command = z,z,z,z,z,a,a,a,z,z,z,a,a,a,z,z,a,z,a
time = 0

[Command]
name = "AI49"
command = z,z,z,z,a,a,a,z,z,z,z,z,a,a,a,z,z,z,z
time = 0

[Command]
name = "AI50"
command = z,z,z,a,a,z,z,z,z,z,z,z,z,z,a,a,z,z,z
time = 0


;------------------------------------------------------------------------------
;-| 超必殺技 |-----------------------------------------------------------------

;※名前が同じならば、違うコマンドでも同じステートの技を出す事が可能。
[Command]
name = "X+Y+Z"
command = c

[Command]
name = "X+Y+Z"
command = x+y+z

[Command]
name = "236SP"
command = ~D, DF, F, y+z

[Command]
name = "236SP"
command = ~D, DF, F, a

[Command]
name = "214SP"
command = ~D, DB, B, y+z

[Command]
name = "214SP"
command = ~D, DB, B, a

[Command]
name = "22SP"
command = ~D, D, y+z

[Command]
name = "22SP"
command = ~D, D, a

;------------------------------------------------------------------------------
;-| 必殺技 |-------------------------------------------------------------------
[Command]
name = "236X"
command = ~D, DF, F, x

[Command]
name = "236Y"
command = ~D, DF, F, y

[Command]
name = "236Z"
command = ~D, DF, F, z

[Command]
name = "214X"
command = ~D, DB, B, x

[Command]
name = "214Y"
command = ~D, DB, B, y

[Command]
name = "214Z"
command = ~D, DB, B, z

[Command]
name = "22X"
command = ~D, D, x

[Command]
name = "22Y"
command = ~D, D, y

[Command]
name = "22Z"
command = ~D, D, z

;------------------------------------------------------------------------------
;-| キー２回連続入力 |---------------------------------------------------------

[Command]
name = "FF"       ;必須コマンド名
command = F, F
time = 10

[Command]
name = "BB"       ;必須コマンド名
command = B, B
time = 10

;------------------------------------------------------------------------------
;-| 同時押し |-----------------------------------------------------------------

[Command]
name = "recovery" ;必須コマンド名
command = x
time = 1

[Command]
name = "recovery" ;必須コマンド名
command = y
time = 1

[Command]
name = "recovery" ;必須コマンド名
command = z
time = 1

[Command]
name = "x+y"
command = x+y
time = 1

[Command]
name = "x+y"
command = b
time = 1

[Command]
name = "y+z"
command = y+z
time = 1

[Command]
name = "y+z"
command = a
time = 1

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------
;-| ボタン単発 |---------------------------------------------------------------

[Command]
name = "a"
command = x+y
time = 1

[Command]
name = "b"
command = y+b
time = 1

[Command]
name = "c"
command = x+y+z
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1

[command]
name = "fwd"
command = F
time = 1

[command]
name = "back"
command = B
time = 1

[command]
name = "up"
command = U
time = 1

[command]
name = "down"
command = D
time = 1

[Command]
name = "start"
command = s
time = 1

;---------------------------
[Command]
name = "hold_a"
command = /a

[Command]
name = "hold_b"
command = /b

[Command]
name = "hold_c"
command = /c

;------------------------------------------------------------------------------
;-| 方向キー |-----------------------------------------------------------------

[Command]
name = "holdfwd"   ;必須コマンド名
command = /$F
time = 1

[Command]
name = "holdback"  ;必須コマンド名
command = /$B
time = 1

[Command]
name = "holdup"    ;必須コマンド名
command = /$U
time = 1

[Command]
name = "holddown"  ;必須コマンド名
command = /$D
time = 1

;============================================================================== 第４部
; ステートエントリーパート（技などを出せるようにするための条件を設定）
;==============================================================================
;------------------------------------------------------------------------------
; コマンド名と入力するコマンドを設定しただけじゃ意味が無いので、ここから
;「実際に入力したコマンドでどの番号のステートをどういう条件で出せるか」
; を決めなければならない。
;
; ステートコントローラ「ChangeState」しか使わないけど、
; そんなに難しくないのでトリガーを覚えてたらすぐ出来る。
;
; ここさえ押さえておけば簡単なトリガー設定の流れは覚えられるかと。
;
; エントリーの順番にはある程度の法則があるけど、
; おまけフォルダの「小ネタ.txt」を参照。（波動拳が暴発????????）
;
; ChangeStateなどステートコントローラの基本的な設置例は
; おまけフォルダの「テンプレート.txt」を参照。
;------------------------------------------------------------------------------
; ■準常時監視ステート（－１）■
; コマンドファイル（のステートエントリーパート）に必要な項目です。
; 絶対に消してはいけないので要注意。
;
; 通常の食らい状態以外の「P2StateNo」や「TargetState」等で制御された、
; 作成者が任意に指定した相手側の食らいステートに限り、
; 登録したステートコントローラが有効にはなりません。
;------------------------------------------------------------------------------

[Statedef -1] ;←この行は絶対に消さないでね。必須項目です。

;==============================================================================
; 特別攻撃
;==============================================================================

[State -1, X+Y+Z]
type = ChangeState
triggerall = var(59) <= 0
triggerall = (command = "X+Y+Z")
triggerall = (StateType != A)
triggerall = power >= 3000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2800

[State -1, J214SP]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214SP")
triggerall = (StateType = A)
triggerall = power >= 1000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2240

[State -1, 214SP]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214SP")
triggerall = (StateType != A)
triggerall = power >= 1000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2200

[State -1, J236SP]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236SP")
triggerall = (StateType = A)
triggerall = power >= 1000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2140

[State -1, 236SP]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236SP")
triggerall = (StateType != A)
triggerall = power >= 1000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2100

[State -1, 22SP]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "22SP")
triggerall = (StateType != A)
triggerall = power >= 1000
trigger1 = Ctrl
trigger2 = Var(17) = [1,2]
value = 2300

;==============================================================================
; 攻性防禦
;==============================================================================

[State -1, 空中攻性防禦]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y+z")
triggerall = (StateType = A)
trigger1 = Ctrl
value = 3020

[State -1, 屈攻性防禦]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y+z")
triggerall = (command = "holddown")
triggerall = (StateType != A)
trigger1 = Ctrl
value = 3010

[State -1, 地上攻性防禦]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y+z")
triggerall = (command != "holddown")
triggerall = (StateType != A)
trigger1 = Ctrl
value = 3000

;==============================================================================
; 必殺技
;==============================================================================
[State -1, J214Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214Z")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1260

[State -1, J214Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214Y")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1250

[State -1, J214X]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214X")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1240

[State -1, 214Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214Z")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1220

[State -1, 214Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214Y")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1210

[State -1, 214X]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "214X")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1200

[State -1, J236Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236Z")
triggerall = (StateType = A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1160

[State -1, J236Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236Y")
triggerall = (StateType = A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1150

[State -1, J236X]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236X")
triggerall = (StateType = A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1140

[State -1, 236Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236Z")
triggerall = (StateType != A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1120

[State -1, 236Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236Y")
triggerall = (StateType != A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1110

[State -1, 236X]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "236X")
triggerall = (StateType != A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1100

[State -1, 22Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "22Z")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1320

[State -1, 22Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "22Y")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1310

[State -1, 22X]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "22X")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1300

;==============================================================================
; 特殊技
;==============================================================================

[State -1, 空中投げ]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x+y")
triggerall = (StateType = A)
trigger1 = Ctrl
value = 850

[State -1, 投げ]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x+y")
triggerall = (StateType != A)
trigger1 = Ctrl
value = 800

[State -1, J2Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType = A)
triggerall = command = "holddown"
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1020

[State -1, 6Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType != A)
triggerall = command = "holdfwd"
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1010

[State -1, 6Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command = "holdfwd"
trigger1 = Ctrl
trigger2 = Var(17) = 1
value = 1000

;==============================================================================
; チェーンコンボ
;==============================================================================

[State -1, 斜めJY]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType = A)
triggerall = Vel X != 0
triggerall = Var(17) = 1
trigger1 = Stateno = 600
value = 615

[State -1, 垂直JY]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType = A)
triggerall = Vel X = 0
triggerall = Var(17) = 1
trigger1 = Stateno = 600
value = 610

[State -1, 遠5Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400 || Stateno = 201 || Stateno = 401 || Stateno = 210 || Stateno = 410 || Stateno = 215
value = 225

[State -1, 2Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command = "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400 || Stateno = 201 || Stateno = 401
value = 410

[State -1, 近5Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = p2bodydist x <= 20
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400 || Stateno = 201 || Stateno = 401
value = 210

[State -1, 遠5Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400 || Stateno = 201 || Stateno = 401 || Stateno = 210 || Stateno = 410
value = 215

[State -1, 2X-2]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command = "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400
value = 401

[State -1, 2X-1]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command = "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 201 || Stateno = 401
value = 400

[State -1, 5X-2]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 200 || Stateno = 400
value = 201

[State -1, 5X-1]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = Var(17) = 1
trigger1 = Stateno = 201 || Stateno = 401
value = 200

;==============================================================================
; 通常技
;==============================================================================

[State -1, 斜めJZ]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType = A)
triggerall = Vel X != 0
trigger1 = Ctrl
value = 625

[State -1, 垂直JZ]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType = A)
triggerall = Vel X = 0
trigger1 = Ctrl
value = 620

[State -1, 斜めJY]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType = A)
triggerall = Vel X != 0
trigger1 = Ctrl
value = 615

[State -1, 垂直JY]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType = A)
triggerall = Vel X = 0
trigger1 = Ctrl
value = 610

[State -1, JX]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType = A)
trigger1 = Ctrl
value = 600

[State -1, 2Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
value = 420

[State -1, 近5Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = p2bodydist x <= 15
trigger1 = Ctrl
value = 220

[State -1, 遠5Z]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "z")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = p2bodydist x > 15
trigger1 = Ctrl
value = 225

[State -1, 2Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
value = 410

[State -1, 近5Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = p2bodydist x <= 15
trigger1 = Ctrl
value = 210

[State -1, 遠5Y]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "y")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = p2bodydist x > 15
trigger1 = Ctrl
value = 215

[State -1, 2X-2]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command = "holddown"
triggerall = Stateno = 200 || Stateno = 400
trigger1 = AnimElem = 4
value = 401

[State -1, 2X-1]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
trigger2 = Stateno = 201 || Stateno = 401
trigger2 = AnimElem = 4
value = 400

[State -1, 5X-2]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command != "holddown"
triggerall = Stateno = 200 || Stateno = 400
trigger1 = AnimElem = 4
value = 201

[State -1, 5X-1]
type = ChangeState
triggerall = var(59)<=0
triggerall = (command = "x")
triggerall = (StateType != A)
triggerall = command != "holddown"
trigger1 = Ctrl
trigger2 = Stateno = 201 || Stateno = 401
trigger2 = AnimElem = 4
value = 200

;==============================================================================
; 移動関連
;==============================================================================
;------------------------------------------------------------------------------

[State -1, フロントステップ]
type = ChangeState
value = 100
triggerall = var(59)<=0
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, バックステップ]
type = ChangeState
value = 105
triggerall = var(59)<=0
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, 挑発]
type = ChangeState
value = 195
triggerall = var(59)<=0
triggerall = command = "start"
triggerall = (StateType != A)
trigger1 = ctrl

[State -1, 受身]
type = ChangeState
triggerall = var(59)<=0
triggerall = var(20) = 0
triggerall = stateno = 5100
triggerall = Alive = 1
trigger1 = (command = "a")
trigger2 = (command = "b")
trigger3 = (command = "c")
trigger4 = (command = "x")
trigger5 = (command = "y")
trigger6 = (command = "z")
value = 4000


;===========================================================================
;===========================================================================
; AI用ChangeState　
;===========================================================================
;######################################
[State -1, X+Y+Z]
type = ChangeState
triggerall = var(59) > 0
triggerall = (StateType != A)
triggerall = power >= 3000
triggerall = Ctrl || Var(17) = [1,2]
triggerall = partner,name = "hiziri"
trigger1 = partner,stateno = [3500,3510]
trigger2 = partner,movetype = A
trigger2 = enemynear,movetype = H && enemynear,time > 8
trigger2 = enemynear,pos y > -70 && enemynear,pos y < -20
trigger2 = random < 400
trigger3 = partner,stateno = 2010
trigger3 = enemynear,movetype = H
value = 2800

[State -1, 236Z]
type = ChangeState
triggerall = var(59) > 0
triggerall = (StateType != A)
triggerall = numhelper(1105) = 0
triggerall = numhelper(1115) = 0
triggerall = numhelper(1125) = 0
triggerall = Ctrl
triggerall = Var(17) = 1
triggerall = partner,name = "hiziri"
trigger1 = partner,movetype = H
trigger1 = abs(pos x - enemynear,pos x) > 100
trigger2 = abs(pos x - partner,pos x) > 90
trigger2 = random < 350
value = 1120
;=++++++++++++++++++++++++++++++++++++++++++++++
[state -3, 対人用固め連携]
type = Varset
triggerall = (var(59)=[1,4])||(fvar(39)>0)
triggerall = !ishelper
triggerall = var(57) = 0
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = ((stateno=[200,201])||(stateno=[400,401])) && moveguarded && var(17) = 1
trigger1 = var(43) = [86,95]
trigger1 = var(42) := 1
trigger2 = ((stateno=[200,201])||(stateno=[210,215])||(stateno=[400,401])) && moveguarded && var(17) = 1
trigger2 = var(43) = [96,100]
trigger2 = var(42) := 2
trigger3 = var(41) = 2
trigger3 = stateno = [100,101]
trigger3 = var(42) := 3
V = 41
value = var(42)

[state -3, 対人用固め連携]
type = ChangeState
triggerall = (var(59)=[1,4])||(fvar(39)>0)
triggerall = var(57) = 0
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),const(size.head.pos.Y)<=-35)
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = enemynear(var(44)),statetype!=L
trigger1 = stateno = 200 && moveguarded && var(17) = 1
trigger1 = p2bodydist X = [-5,2]
trigger1 = var(43) = [1,25]
trigger1 = var(42) := 201
trigger2 = stateno = 200 && moveguarded && var(17) = 1
trigger2 = ((var(43)=[26,50])&&(p2bodydist X<=2))||((var(43)=[1,25])&&(p2bodydist X>2)&&(p2bodydist X!=[15,25]))
trigger2 = var(42) := 215-5*(p2bodydist X<=2)
trigger3 = stateno = 200 && moveguarded && var(17) = 1
trigger3 = ((var(43)=[51,80])&&(p2bodydist X<=2))||((var(43)=[26,80])&&(p2bodydist X=[3,30]))||((var(43)=[26,85])&&(p2bodydist X>30))||((var(43)=[1,25])&&(p2bodydist X=[15,25]))
trigger3 = var(42) := 410
trigger4 = stateno = 200 && moveguarded && var(17) = 1
trigger4 = p2bodydist X<=30
trigger4 = var(43) = [81,85]
trigger4 = var(42) := 1000
trigger5 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger5 = var(43) = [1,25]
trigger5 = var(42) := 215-5*(p2bodydist X<=25)
trigger6 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger6 = var(43) = [26,65]
trigger6 = var(42) := 410
trigger7 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger7 = ((var(43)=[66,75])&&(p2bodydist X<=30))||((var(43)=[66,85])&&(p2bodydist X>30))
trigger7 = var(42) := 1200
trigger8 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger8 = var(43) = [76,85]
trigger8 = p2bodydist X<=30
trigger8 = var(42) := 1000
trigger9 = stateno = 215 && moveguarded && var(17) = 1
trigger9 = ((var(43)=[1,30])&&(p2bodydist X<=30))||((var(43)=[1,40])&&(p2bodydist X>30))
trigger9 = var(42) := 1200
trigger10 = stateno = 215 && moveguarded && var(17) = 1
trigger10 = var(43) = [31,40]
trigger10 = p2bodydist X<=30
trigger10 = var(42) := 1000
trigger11 = stateno = 215 && moveguarded && var(17) = 1
trigger11 = var(43) = [41,50]
trigger11 = var(42) := 1100
trigger12 = stateno = 210 && moveguarded && var(17) = 1
trigger12 = var(43) = [1,60]
trigger12 = var(42) := 215
trigger13 = stateno = 210 && moveguarded && var(17) = 1
trigger13 = var(43) = [61,70]
trigger13 = p2bodydist X<=40
trigger13 = var(42) := 1000
trigger14 = stateno = 210 && moveguarded && var(17) = 1
trigger14 = ((var(43)=[71,95])&&(p2bodydist X<=30))||((var(43)=[61,95])&&(p2bodydist X>30))
trigger14 = var(42) := 1200
trigger15 = stateno = 410 && moveguarded && var(17) = 1
trigger15 = p2bodydist X <= 47
trigger15 = var(43) = [1,50]
trigger15 = var(42) := 215
trigger16 = stateno = 410 && moveguarded && var(17) = 1
trigger16 = var(43) = [51,65]
trigger16 = p2bodydist X<=30
trigger16 = var(42) := 1000
trigger17 = stateno = 410 && moveguarded && var(17) = 1
trigger17 = p2bodydist X <= 62
trigger17 = ((var(43)=[66,95])&&(p2bodydist X<=30))||((var(43)=[51,95])&&(p2bodydist X>30))||((var(43)=[1,50])&&(p2bodydist X>47))
trigger17 = var(42) := 1200
trigger18 = stateno = 400 && moveguarded && var(17) = 1
trigger18 = var(43) = [1,20]
trigger18 = var(42) := 401
trigger19 = stateno = 400 && moveguarded && var(17) = 1
trigger19 = (var(43)=[21,70])||((var(43)=[71,80])&&(p2bodydist X=[15,25]))
trigger19 = var(42) := 410
trigger20 = stateno = 400 && moveguarded && var(17) = 1
trigger20 = ((var(43)=[71,80])&&(p2bodydist X<=30)&&(p2bodydist X!=[15,25]))||((var(43)=[71,85])&&(p2bodydist X>30))
trigger20 = var(42) := 215-5*(p2bodydist X<=25)
trigger21 = stateno = 400 && moveguarded && var(17) = 1
trigger21 = var(43) = [81,85]
trigger21 = p2bodydist X<=30
trigger21 = var(42) := 1000
trigger22 = ctrl && var(41) = 2
trigger22 = statetype != A
trigger22 = var(42) := 99+(fvar(39)>0)
trigger23 = ctrl && var(41) = 3
trigger23 = statetype != A
trigger23 = enemynear(var(44)),statetype !=A
trigger23 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger23 = p2bodydist X < 30
trigger23 = p2bodydist X >= -5
trigger23 = var(42) := 800
trigger24 = ctrl && var(41) = 1
trigger24 = statetype != A
trigger24 = var(42) := 39+(fvar(39)>0)
trigger25 = ctrl && var(41) = 1
trigger25 = statetype = A && vel Y < 0
trigger25 = var(42) := 600
trigger26 = ctrl && var(41) = 1
trigger26 = (var(43)=[1,50])||(p2bodydist X!=[-20,20])
trigger26 = statetype = A && vel Y >= 0
trigger26 = var(42) := 615
trigger27 = ctrl && var(41) = 1
trigger27 = p2bodydist X = [-20,20]
trigger27 = var(43) = [51,100]
trigger27 = statetype = A && vel Y >= 0
trigger27 = var(42) := 1020
value = var(42)

[state -3, 対人用固め連携]
type = ChangeState
triggerall = (var(59)=[1,4])||(fvar(39)>0)
triggerall = var(57) = 0
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),const(size.head.pos.Y)>-35)
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = enemynear(var(44)),statetype!=L
trigger1 = stateno = 200 && moveguarded && var(17) = 1
trigger1 = p2bodydist X = [-5,20]
trigger1 = var(43) = [1,25]
trigger1 = var(42) := 201
trigger2 = stateno = 200 && moveguarded && var(17) = 1
trigger2 = ((var(43)=[26,50])&&(p2bodydist X<=2))||((var(43)=[1,25])&&(p2bodydist X>2)&&(p2bodydist X!=[15,25]))
trigger2 = var(42) := 215-5*(p2bodydist X<=25)
trigger3 = stateno = 200 && moveguarded && var(17) = 1
trigger3 = ((var(43)=[51,80])&&(p2bodydist X<=2))||((var(43)=[26,80])&&(p2bodydist X=[3,30]))||((var(43)=[26,85])&&(p2bodydist X>30))||((var(43)=[1,25])&&(p2bodydist X=[15,25]))
trigger3 = var(42) := 410
trigger4 = stateno = 200 && moveguarded && var(17) = 1
trigger4 = p2bodydist X<=30
trigger4 = var(43) = [81,85]
trigger4 = var(42) := 1000
trigger5 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger5 = var(43) = [1,25]
trigger5 = var(42) := 215-5*(p2bodydist X<=25)
trigger6 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger6 = var(43) = [26,65]
trigger6 = var(42) := 410
trigger7 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger7 = ((var(43)=[66,75])&&(p2bodydist X<=30))||((var(43)=[66,85])&&(p2bodydist X>30))
trigger7 = var(42) := 1200
trigger8 = stateno = (201+statetype=C*200) && moveguarded && var(17) = 1
trigger8 = var(43) = [76,85]
trigger8 = p2bodydist X<=30
trigger8 = var(42) := 1000
trigger9 = stateno = 215 && moveguarded && var(17) = 1
trigger9 = ((var(43)=[1,30])&&(p2bodydist X<=30))||((var(43)=[1,40])&&(p2bodydist X>30))
trigger9 = var(42) := 1200
trigger10 = stateno = 215 && moveguarded && var(17) = 1
trigger10 = var(43) = [31,40]
trigger10 = p2bodydist X<=30
trigger10 = var(42) := 1000
trigger11 = stateno = 215 && moveguarded && var(17) = 1
trigger11 = var(43) = [41,50]
trigger11 = var(42) := 1100
trigger12 = stateno = 210 && moveguarded && var(17) = 1
trigger12 = var(43) = [1,60]
trigger12 = var(42) := 215
trigger13 = stateno = 210 && moveguarded && var(17) = 1
trigger13 = var(43) = [61,70]
trigger13 = p2bodydist X<=30
trigger13 = var(42) := 1000
trigger14 = stateno = 210 && moveguarded && var(17) = 1
trigger14 = ((var(43)=[71,95])&&(p2bodydist X<=30))||((var(43)=[61,95])&&(p2bodydist X>30))
trigger14 = var(42) := 1200
trigger15 = stateno = 410 && moveguarded && var(17) = 1
trigger15 = 0
trigger15 = var(42) := 215
trigger16 = stateno = 410 && moveguarded && var(17) = 1
trigger16 = var(43) = [51,65]
trigger16 = p2bodydist X<=30
trigger16 = var(42) := 1000
trigger17 = stateno = 410 && moveguarded && var(17) = 1
trigger17 = 0
trigger17 = var(42) := 1200
trigger18 = stateno = 400 && moveguarded && var(17) = 1
trigger18 = var(43) = [1,20]
trigger18 = var(42) := 401
trigger19 = stateno = 400 && moveguarded && var(17) = 1
trigger19 = var(43) = [21,80]
trigger19 = var(42) := 410
trigger20 = stateno = 400 && moveguarded && var(17) = 1
trigger20 = 0
trigger20 = var(42) := 215-5*(p2bodydist X<=25)
trigger21 = stateno = 400 && moveguarded && var(17) = 1
trigger21 = p2bodydist X<=30
trigger21 = var(43) = [81,85]
trigger21 = var(42) := 1000
trigger22 = ctrl && var(41) = 2
trigger22 = statetype != A
trigger22 = var(42) := 99+(fvar(39)>0)
trigger23 = ctrl && var(41) = 3
trigger23 = statetype != A
trigger23 = enemynear(var(44)),statetype !=A
trigger23 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger23 = p2bodydist X < 32
trigger23 = p2bodydist X >= -5
trigger23 = var(42) := 800
trigger24 = ctrl && var(41) = 1
trigger24 = statetype != A
trigger24 = var(42) := 39+(fvar(39)>0)
trigger25 = ctrl && var(41) = 1
trigger25 = statetype = A && vel Y < 0
trigger25 = var(42) := 600
trigger26 = ctrl && var(41) = 1
trigger26 = (var(43)=[1,50])||(p2bodydist X!=[-20,20])
trigger26 = statetype = A && vel Y >= 0
trigger26 = var(42) := 610
trigger27 = ctrl && var(41) = 1
trigger27 = p2bodydist X = [-20,20]
trigger27 = var(43) = [51,100]
trigger27 = statetype = A && vel Y >= 0
trigger27 = var(42) := 1020
value = var(42)

;===========================================================================

[state -3, 神風]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
triggerall = Power >= 3000
triggerall = enemynear(var(44)),statetype!=L
triggerall = var(51)>0
triggerall = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger1 = var(17) = [1,2]
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = (var(57)= [6,7])||(var(57)=13)||(var(57)=16)
trigger1 = stateno = 1320 && movehit && time > 6
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = var(57)= 4
trigger2 = ((enemynear(var(44)),backedgebodydist>20)||(frontedgebodydist>75))
trigger2 = ((ctrl)||(stateno=19)) && (enemynear(var(44)),vel Y>0) && (p2bodydist Y = [-90,-50])
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = (var(57)=9)
trigger3 = var(17) = [1,2]
trigger3 = (stateno = [210,215]) && movehit
trigger4 = (var(59)>2)||(fvar(39)>0)
trigger4 = var(17) = [1,2]
trigger4 = var(57) = 0
trigger4 = enemynear(var(44)),statetype = A
trigger4 = (stateno=1310||stateno=1320)&&movehit
trigger4 = (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger5 = p2bodydist Y = [-75,-35]
trigger5 = enemynear(var(44)),vel Y>0
trigger5 = enemynear(var(44)),statetype = A
trigger5 = (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger5 = var(57)=14
trigger5 = ((stateno=210)&&(movehit)&&(var(17)=[1,2]))||((ctrl)||(stateno=19))
trigger6 = var(57) = 17
trigger6 = enemynear(var(44)),Vel Y!=0
trigger6 = enemynear(var(44)),statetype = A
trigger6 = ((stateno=3003||stateno=3013)&&movehit&&var(17)=1)||((ctrl)||(stateno=19))
trigger6 = (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
Trigger6 = (P2BodyDist X-(enemynear(var(44)),Vel X*6))=[30,160]
Trigger6 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*10+0.4*45)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-35,-20]
trigger7 = var(57) = 22
trigger7 = enemynear(var(44)),Vel Y!=0
trigger7 = enemynear(var(44)),statetype = A
trigger7 = ((ctrl)||(stateno=19))
trigger7 = (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
Trigger7 = (P2BodyDist X-(enemynear(var(44)),Vel X*6))=[30,160]
Trigger7 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*10+0.5*45)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-35,-20]
value = 2800

[state -3, 特攻人間迫砲]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
triggerall = Power >= 1000
trigger1 = (power < 3000)||(var(59)=1)||(var(51)=0)
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = var(57)= 7
trigger1 = var(17) = [1,2]
trigger1 = ((stateno = 215)||((stateno=210)&&(var(47)=[3,4]))) && movehit
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = (power < 3000)||(var(59)=1)||(var(51)=0)||(var(57)=19)
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = var(17) = [1,2]
trigger2 = (var(57)=6)||(var(57)=13)||(var(57)=16)||(var(57)=19)
trigger2 = stateno = 1320 && movehit && time > 6
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = var(17) = [1,2]
trigger3 = (var(57)=8)
trigger3 = stateno = 1320 && movehit && time > 6
trigger3 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = var(57):=23||1
value = 2300

[state -3, 空中特攻徹甲脚]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = Power >= 1000
triggerall = var(51) != 2
triggerall = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger1 = stateno = 1260 && hitcount = 3
trigger1 = var(51)=0
trigger1 = var(17) = [1,2]
trigger1 = (var(57)=4)||(var(57)=11)
trigger1 = movehit
trigger2 = var(51)=0
trigger2 = stateno = 1220 && hitcount = 3
trigger2 = var(17) = [1,2]
trigger2 = (var(57)=9)||(var(57)=21)||(var(57)=17)||(var(57)=22)
trigger2 = movehit
value = 2240

[state -3, 地上特攻徹甲脚]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = Power >= 1000
triggerall = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger1 = (var(51)=0)||(var(51)=1&&((power<3000)||(var(59)=1)))
trigger1 = ((prevstateno!=[400,401])&&(var(59)=2))||(var(59)=1)
trigger1 = var(17) = [1,2]
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = stateno = 215
trigger1 = movehit && (p2bodydist X >75)
trigger2 = (var(51)=0)||(var(51)=1&&((power<3000)||(var(59)=1)))
trigger2 = ((prevstateno!=[400,401])&&(var(59)=2))||(var(59)=1)
trigger2 = var(17) = [1,2]
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = (stateno=410)&&(p2bodydist X >73)
trigger2 = movehit
trigger3 = (var(59)>2)||(fvar(39)>0)
trigger3 = var(17) = [1,2]
trigger3 = ((power = [1000,2999])&&((enemynear(var(44)),backedgebodydist>20)||(frontedgebodydist>115)))
trigger3 = var(51)=[0,1]
trigger3 = var(57)= 0
trigger3 = (stateno=1310||stateno=1320)&&movehit 
value = 2200

[state -3, 空中特攻電光弾]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = Power >= 1000
triggerall = var(51) != 2
triggerall = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger1 = (var(51)=0)||((var(51)=1)&&(var(50)=1))
trigger1 = stateno = 1300 && moveguarded
trigger1 = var(17) = [1,2]
trigger1 = time >= 12
trigger1 = p2bodydist X >= 0
trigger2 = stateno = 1310 && moveguarded
trigger2 = var(17) = [1,2]
trigger2 = time >= 16
trigger2 = p2bodydist X >= 0
trigger3 = stateno = 1220 && movehit && hitcount = 3
trigger3 = var(17) = [1,2]
trigger3 = (var(57)!=9)&&(var(57)!=17)
trigger3 = (enemynear(var(44)),life<=30) 
value = 2140

[state -3, 地上特攻電光弾]
type = ChangeState
triggerall = (var(59)>1)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (StateType != A)
triggerall = Power >= 1000
trigger1 = (var(59)>2)||(fvar(39)>0)
trigger1 = var(17) = [1,2]
trigger1 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = ((power = [1000,2999])&&((enemynear(var(44)),backedgebodydist<=20)&&(frontedgebodydist<=115)))
trigger1 = var(51)=[0,1]
trigger1 = var(57)= 0
trigger1 = (stateno=1310||stateno=1320)&&movehit
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(51)=[0,1]
trigger2 = var(17) = [1,2]
trigger2 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger2 = stateno = 1320 && moveguarded
trigger2 = p2bodydist X >= 0 
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 2100

;===========================================================================

[state -3, 空中C徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
triggerall = var(17) = 1
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = var(57)=4 && ((power < 3000)||(var(59)=1)||(var(51)=0))
trigger1 = stateno = 615 && movehit && time > 9
trigger1 = enemynear(var(44)),backedgebodydist > 20
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(57)=11
trigger2 = stateno = 615 && movehit && time > 9
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1260

[state -3, 空中B徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
triggerall = var(17) = 1
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = (stateno = [610,615]) && movehit
trigger1 = var(57)=0
trigger1 = enemynear(var(44)),statetype = A
trigger1 = p2bodydist X >= 0
trigger1 = p2bodydist Y <= 20
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1250

[state -3, 空中A徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = !ishelper
triggerall = var(17) = 1
triggerall = (StateType = A)
trigger1 = (stateno = [610,615]) && moveguarded
trigger1 = var(57)=0
trigger1 = p2bodydist X >= 0
trigger1 = p2bodydist Y <= 20
trigger1 = enemynear(var(44)),statetype = A
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1240

[state -3, 地上C徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = var(57)=8
trigger1 = stateno = 210 && movehit
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(17) = 1
trigger2 = (power < 3000)||(var(59)=1)||(var(51)=0)||(var(57)=15)
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(57)=9)||(var(57)=15)||(var(57)=21)
trigger2 = (stateno = [210,215]) && movehit
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = (enemynear(var(44)),life<=70)||((enemynear(var(44)),life<=150)&&(power>=1000)&&(var(51)=0))
trigger3 = power<3000
trigger3 = var(17)=1
trigger3 = var(57)=0
trigger3 = (stateno=3003||stateno=3013) && movehit && time >= 23
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger4 = (enemynear(var(44)),life<=70)||((enemynear(var(44)),life<=150)&&(power>=1000)&&(var(51)=0))
trigger4 = var(57) = 17
trigger4 = enemynear(var(44)),Vel Y!=0
trigger4 = enemynear(var(44)),statetype = A
trigger4 = ((stateno=3003||stateno=3013)&&movehit&&var(17)=1)||((ctrl)||(stateno=19))
trigger4 = (enemynear(var(44)),movetype=H)&&(enemynear(var(44)),stateno!=[120,159])
Trigger4 = (P2BodyDist X-(enemynear(var(44)),Vel X*6))=[-5,110]
Trigger4 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*10+0.4*45)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-25,-20]
trigger5 = (enemynear(var(44)),life<=70)||((enemynear(var(44)),life<=150)&&(power>=1000)&&(var(51)=0))
trigger5 = var(17) = 1
trigger5 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger5 = stateno = 215
trigger5 = (power < 3000)||(var(59)=1)||(var(51)=0)
trigger5 = movehit && (p2bodydist X >67) && (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger5 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger6 = (enemynear(var(44)),life<=70)||((enemynear(var(44)),life<=150)&&(power>=1000)&&(var(51)=0))
trigger6 = var(17) = 1
trigger6 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger6 = (stateno = 410)&&(p2bodydist X >47)
trigger6 = (power < 3000)||(var(59)=1)||(var(51)=0)||((prevstateno!=[400,401])&&(var(59)<=2))
trigger6 = movehit && (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger6 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1220

[state -3, 地上B徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = (enemynear(var(44)),life>70)&&((enemynear(var(44)),life>150)||(power<1000)||(var(51)!=0))
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = stateno = 210
trigger1 = (power < 3000)||(var(59)=1)||(var(51)=0)
trigger1 = movehit && (p2bodydist X >67) && (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = (enemynear(var(44)),life>70)&&((enemynear(var(44)),life>150)||(power<1000)||(var(51)!=0))
trigger2 = var(17) = 1
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = (stateno=410)&&((p2bodydist X>47)&&(enemynear(var(44)),const(size.head.pos.Y)<=-35))
trigger2 = (power < 3000)||(var(59)=1)||(var(51)=0)||((prevstateno!=[400,401])&&(var(59)<=2))
trigger2 = movehit && (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = (enemynear(var(44)),life>70)&&((enemynear(var(44)),life>150)||(power<1000)||(var(51)!=0))
trigger3 = power<3000
trigger3 = var(17)=1
trigger3 = var(57)=0
trigger3 = (stateno=3003||stateno=3013) && movehit && time >= 23
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger4 = (enemynear(var(44)),life>70)&&((enemynear(var(44)),life>150)||(power<1000)||(var(51)!=0))
trigger4 = var(57) = 17
trigger4 = power<3000
trigger4 = enemynear(var(44)),Vel Y!=0
trigger4 = enemynear(var(44)),statetype = A
trigger4 = ((stateno=3003||stateno=3013)&&movehit&&var(17)=1)||((ctrl)||(stateno=19))
trigger4 = (enemynear(var(44)),movetype=H)&&(enemynear(var(44)),stateno!=[120,159])
Trigger4 = (P2BodyDist X-(enemynear(var(44)),Vel X*6))=[-5,110]
Trigger4 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*10+0.4*45)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-25,-10]
trigger5 = var(57) = 22
trigger5 = enemynear(var(44)),Vel Y!=0
trigger5 = enemynear(var(44)),statetype = A
trigger5 = ((ctrl)||(stateno=19))
trigger5 = (enemynear(var(44)),movetype=H)&&(enemynear(var(44)),stateno!=[120,159])
Trigger5 = (P2BodyDist X-(enemynear(var(44)),Vel X*6))=[-5,110]
Trigger5 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*10+0.5*45)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-25,-10]
trigger6 = var(17) = 1
trigger6 = enemynear(var(44)),statetype = A
trigger6 = enemynear(var(44)),movetype = H
trigger6 = (var(57)=8)
trigger6 = power<950
trigger6 = (stateno=220) && movehit
trigger6 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1210

[state -3, 地上A徹甲脚]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = var(57) = 2
trigger1 = (stateno = [210,215]) && movehit && time>=8
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(57)=2)
trigger2 = enemynear(var(44)),pos Y+enemynear(var(44)),vel Y*9+enemynear(var(44)),gethitvar(yaccel)*9*4=[-55,-1]
trigger2 = ((ctrl)||(stateno=19))
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = var(17) = 1
trigger3 = var(57)=10
trigger3 = stateno = 220 && movehit && time>=8
trigger3 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger4 = (stateno=220)&&(moveguarded)&&(var(59)>4)
trigger4 = (random<=var(59)*24+30)||fvar(39)>0
trigger4 = var(17) = 1
trigger4 = (enemynear(var(44)),backedgebodydist>20)||(p2bodydist X>=70)
trigger5 = var(17)=1
trigger5 = var(57)=12
trigger5 = (stateno = [210,215]) && movehit
trigger5 = enemynear(var(44)),statetype = A
trigger5 = enemynear(var(44)),movetype = H
trigger6 = var(17) = 1
trigger6 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger6 = ((stateno=410)&&(p2bodydist X>60))||((stateno=215)&&(p2bodydist X>50))
trigger6 = (var(59)>4)&&(moveguarded)
trigger7 = enemynear(var(44)),Stateno != [120,159]
Trigger7 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger7 = ((ctrl)||(stateno=19)) && (enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C) && (p2bodydist X = [71,90])
Trigger7 = (Random<=(var(59)=1)*5+(var(59)=2)*12+(var(59)=3)*10+(var(59)=4)*8)
Trigger7 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger7 = fvar(39)=0
value = 1200

[state -3, C人間迫砲]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
trigger1 = var(17) = 1
trigger1 = power >= 1000
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = (var(57)=6)||((var(57)=7)&&(power>=3000))||(var(57)=16)
trigger1 = ((stateno = 215)||((stateno=210)&&((var(47)=[3,4])||((p2bodydist X<=25)&&(enemynear(var(44)),vel Y>0))))) && movehit
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(17) = 1
trigger2 = power >= 1000
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(57)= 13)
trigger2 = stateno = 210 && movehit
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger3 = var(59)>4
trigger3 = ((ctrl)||(stateno=19))
trigger3 = enemynear(var(44)),movetype=A
trigger3 = enemynear(var(44)),hitdefattr=SCA,NA,SA,NT,ST
trigger3 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
Trigger3 = (P2BodyDist X=[-10,50])||((P2BodyDist X=[51,80])&&(enemynear(var(44)),hitdefattr=SCA,NT,ST))
Trigger3 = !P2BodyDist Y
trigger3 = (enemynear(var(44)),vel X >= 0)
Trigger3 = (Random<=500+(power>=1000)*(var(51)=[0,1])*100+(enemynear(var(44)),hitdefattr=SCA,NT,ST)*300)
Trigger3 = enemynear(var(44)),time>=2||enemynear(var(44)),hitdefattr=SCA,NT,ST
Trigger3 = enemynear(var(44)),AnimTime<=-8||enemynear(var(44)),hitdefattr=SCA,NT,ST
trigger4 = (((ctrl)||(stateno=19))&&(p2bodydist X>25))||((stateno=220)&&(movehit)&&(var(17)=1))
trigger4 = var(57)=19
trigger4 = enemynear(var(44)),statetype = A
trigger4 = enemynear(var(44)),movetype = H
trigger5 = var(59)=[1,3]
trigger5 = ((ctrl)||(stateno=19))
trigger5 = var(45)>=60
trigger5 = enemynear(var(44)),statetype!=L
trigger5 = enemynear(var(44)),movetype!=H
Trigger5 = (P2BodyDist X=[-10,60])
Trigger5 = (P2BodyDist Y=[-60,10])
trigger5 = (enemynear(var(44)),vel X>=0)&&(enemynear(var(44)),vel Y>=0)
Trigger5 = (Random<=(100+(var(59)*2*((var(45)-60)/6)/(1+var(50)))))||fvar(39)>0
trigger6 = var(59)=4
trigger6 = ((ctrl)||(stateno=19))
trigger6 = enemynear(var(44)),movetype=A
trigger6 = enemynear(var(44)),hitdefattr=SCA,NA,SA,NT,ST
trigger6 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
Trigger6 = (P2BodyDist X=[-10,50])||((P2BodyDist X=[51,80])&&(enemynear(var(44)),hitdefattr=SCA,NT,ST))
Trigger6 = !P2BodyDist Y
trigger6 = (enemynear(var(44)),vel X >= 0)
Trigger6 = enemynear(var(44)),time>=2||enemynear(var(44)),hitdefattr=SCA,NT,ST
Trigger6 = enemynear(var(44)),AnimTime<=-8||enemynear(var(44)),hitdefattr=SCA,NT,ST
Trigger6 = (Random<=(50+(power>=1000)*(var(51)=[0,1])*20+(enemynear(var(44)),hitdefattr=SCA,NT,ST)*130))
trigger7 = var(17) = 1
trigger7 = enemynear(var(44)),statetype = A
trigger7 = enemynear(var(44)),movetype = H
trigger7 = (var(57)=8)
trigger7 = power>=950
trigger7 = (stateno=220) && movehit
trigger7 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1320

[state -3, B人間迫砲]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
trigger1 = var(59)=[1,4]
trigger1 = ((ctrl)||(stateno=19))
trigger1 = enemynear(var(44)),movetype=A
trigger1 = enemynear(var(44)),hitdefattr=SCA,NA,SA
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
Trigger1 = (P2BodyDist X=[-10,40])
Trigger1 = !P2BodyDist Y
trigger1 = (enemynear(var(44)),vel X >= 0)
Trigger1 = (Random<=(var(59))*110)
Trigger1 = enemynear(var(44)),AnimTime<=-8||var(59)<3
Trigger1 = enemynear(var(44)),Time>=22
Trigger1 = enemynear(var(44)),Time>=40||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
value = 1310

[state -3, A人間迫砲]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
trigger1 = ((ctrl)||(stateno=19))
trigger1 = var(59)=[1,4]
trigger1 = enemynear(var(44)),movetype=A
trigger1 = enemynear(var(44)),hitdefattr=SCA,NA,SA
trigger1 = enemynear(var(44)),statetype = A
Trigger1 = (P2BodyDist X=[-20,30])
Trigger1 = P2BodyDist Y>=-60
trigger1 = (enemynear(var(44)),vel X >= 0)
Trigger1 = (Random<=(var(59))*110)
Trigger1 = enemynear(var(44)),AnimTime<=-6||var(59)<3
Trigger1 = enemynear(var(44)),Time>=22||(var(59)>4)
Trigger1 = enemynear(var(44)),Time>=40||(var(59)>4)||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
trigger2 = ((ctrl)||(stateno=19))
trigger2 = var(59)=[1,3]
trigger2 = enemynear(var(44)),statetype = A
trigger2 = P2BodyDist X = [-5,30]
Trigger2 = ((P2BodyDist Y = [-120,-60])&&(enemynear(var(44)),vel Y>0))
trigger2 = (enemynear(var(44)),vel X>0)
trigger2 = (enemynear(var(44)),movetype!=H)||(enemynear(var(44)),stateno=[150,159])
trigger2 = Random <= var(59)*16
trigger3 = p2bodydist X <= 25
trigger3 = enemynear(var(44)),backedgebodydist <= 10
trigger3 = enemynear(var(44)),statetype = A
trigger3 = (enemynear(var(44)),movetype = H) && (enemynear(var(44)),stateno!=[120,159])
trigger3 = var(17)=1
trigger3 = var(57)=14
trigger3 = stateno = 210
trigger3 = ((var(51)=0)||((var(51)=[1,2])&&(power<3000)))&&movehit
trigger3 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger4 = ((ctrl)||(stateno=19))
trigger4 = var(59)>3
trigger4 = enemynear(var(44)),movetype=A
trigger4 = enemynear(var(44)),hitdefattr=SCA,NA,SA
trigger4 = enemynear(var(44)),statetype = A
Trigger4 = (P2BodyDist X=[-20,30])
Trigger4 = P2BodyDist Y>=-60
trigger4 = (enemynear(var(44)),vel X >= 0)
Trigger4 = (Random<=(var(59)=4)*50+(var(59)=5)*550)
Trigger4 = enemynear(var(44)),AnimTime<=-6
value = 1300

;===========================================================================

[state -3, 立近C]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
triggerall = enemynear(var(44)),statetype != L
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = p2bodydist x <= 25
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype=H&&(enemynear(var(44)),stateno!=[0,159])
trigger1 = (var(57)=10)&&(enemynear(var(44)),vel Y>0)&&(p2bodydist Y>=-80)
trigger1 = ((ctrl)||(stateno=19))
Trigger2 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = enemynear(var(44)),movetype=H&&(enemynear(var(44)),stateno!=[0,159])
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = ((ctrl)||(stateno=19))
trigger3 = (((ctrl)||(stateno=19))&&(p2bodydist X<=25))
trigger3 = var(57)=19
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype=H&&(enemynear(var(44)),stateno!=[0,159])
trigger4 = enemynear(var(44)),statetype = A
trigger4 = enemynear(var(44)),movetype = H
trigger4 = var(57)=8
trigger4 = ((ctrl)||(stateno=19)) && p2bodydist Y = [-155,-120]
value = 220

[state -3, 屈A]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3))||(enemynear(var(44)),movetype=A))
triggerall = ((facing*enemynear(var(44)),facing)<=0)||enemynear(var(44)),movetype=H
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = ((ctrl)||(stateno=19))
trigger1 = p2bodydist X = [-5,30]
Trigger1 = var(57) = 0
trigger1 = (Random<=(var(59)=1)*70+(var(59)=2)*100+(var(59)=3)*110+(var(59)>3)*120)
trigger1 = fvar(39)=0
trigger1 = stateno != 400
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(57)=16)
trigger2 = ((ctrl)||(stateno=19)) && p2bodydist Y >=-65
Trigger3 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger3 = enemynear(var(44)),movetype = H && enemynear(var(44)),stateno != [120,159]
trigger3 = enemynear(var(44)),statetype = S || enemynear(var(44)),statetype = C
trigger3 = ((ctrl)||(stateno=19)) && p2bodydist X = [26,35]
trigger4 = (var(46)=0)||(var(57)=15)
trigger4 = ((ctrl)||(stateno=19))
trigger4 = (var(57)=[12,13])||(var(57)=15)
Trigger4 = (P2BodyDist X-(enemynear(var(44)),Vel X*4))=[-20,70]
Trigger4 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*4+0.5*6)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-15,20]
trigger4 = ((enemynear(var(44)),backedgebodydist<=20)&&(frontedgebodydist<=70))||(var(57)=15)
trigger4 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger5 = ((ctrl)||(stateno=19)) && (Random<=(var(59)=1)*200+(var(59)=2)*500+(var(59)>2)*1000)
trigger5 = p2bodydist X <= 25
trigger5 = p2bodydist Y >= -25
trigger5 = enemynear(var(44)),AnimTime <= -7
trigger5 = enemynear(var(44)),MoveType = I
trigger5 = (enemynear(var(44)),stateno = [200,649])
trigger5 = fvar(39)=0
trigger6 = ((ctrl)||(stateno=19)) && (Random<=(var(59)=1)*200+(var(59)=2)*500+(var(59)>2)*1000)
trigger6 = p2bodydist X <= 25
trigger6 = p2bodydist Y >= -25
trigger6 = enemynear(var(44)),AnimTime <= -7
trigger6 = enemynear(var(44)),MoveType = I
Trigger6 = enemynear(var(44)),StateType = A
Trigger6 = !enemynear(var(44)),Ctrl
trigger6 = enemynear(var(44)),Stateno != [120,159]
trigger6 = fvar(39)=0
value = 400

[state -3, 立A]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = RoundState = 2
Triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),statetype != L
triggerall = ((facing*enemynear(var(44)),facing)<=0)||enemynear(var(44)),movetype=H
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
Trigger1 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))
Trigger1 = enemynear(var(44)),Ctrl
trigger1 = ((ctrl)||(stateno=19)) && p2bodydist X = [0,30]
trigger1 = enemynear(var(44)),const(size.head.pos.Y)<=-35||enemynear(var(44)),statetype=A
Trigger1 = p2bodydist Y >= -75
trigger1 = (Random<=(var(59)=1)*50+(var(59)=2)*65+(var(59)=3)*70+(var(59)>3)*120)
trigger1 = fvar(39)=0
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = frontedgebodydist<=150
trigger2 = enemynear(var(44)),backedgebodydist<=20
trigger2 = (var(57)=[6,7])
trigger2 = ((ctrl)||(stateno=19))
Trigger2 = (P2BodyDist X+(enemynear(var(44)),Vel X*4)*(enemynear(var(44)),backedgebodydist>20))=[-20,30]
Trigger2 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*4+0.5*6)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-40,20]
value = 200

[state -3, 空A]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
TriggerAll = RoundState = 2
triggerall = enemynear(var(44)),statetype != L
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = (var(57)=1)||(var(57)=[3,5])
trigger1 = p2bodydist X = [-5,28]
trigger2 = vel Y <=0
trigger2 = vel X >=0
trigger2 = Ctrl
trigger2 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = fvar(39)=0
trigger2 = enemynear(var(44)),statetype = A
trigger2 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))
trigger2 = p2bodydist X = [-5,28]
trigger2 = (Random<=(var(59)=1)*250+(var(59)=2)*420+(var(59)>2)*600)
value = 600

[state -3, 斜空B]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType = A)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = Vel X != 0
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = var(17) = 1
trigger1 = stateno = 600 && (((var(57)=0)&&(time>=14))||((var(57)>0)&&(time>=18)))
trigger1 = movecontact
trigger1 = movehit||var(59)>4
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger2 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = vel X > 0
trigger2 = vel Y >= 0
trigger2 = p2bodydist X = [-30,30]
trigger2 = p2bodydist Y = [60,100]
trigger2 = ctrl && (Random<=(var(59)=1)*140+(var(59)=2)*260+(var(59)>2)*450)
trigger2 = fvar(39)=0
trigger3 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger3 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger3 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger3 = vel X > 0
trigger3 = vel Y >= 0
trigger3 = p2bodydist X = [0,50]
trigger3 = p2bodydist Y = [60,80]
trigger3 = ctrl && (Random<=(var(59)=1)*150+(var(59)=2)*240+(var(59)>2)*360)
trigger3 = fvar(39)=0
trigger4 = Ctrl
trigger4 = enemynear(var(44)),statetype = A
trigger4 = enemynear(var(44)),movetype = H
trigger4 = var(57)=11
value = 615

[state -3, 垂直空B]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType = A)
triggerall = !ishelper
triggerall = Vel X = 0
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = var(17) = 1
trigger1 = stateno = 600 && ((var(57)=0)||((var(57)>0)&&(time>=18)))
trigger1 = movehit
value = 610

[state -3, 斜空C]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType = A)
triggerall = !ishelper
triggerall = Vel X != 0
TriggerAll = RoundState = 2
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger1 = vel Y > 0
trigger1 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3))||(enemynear(var(44)),movetype=A))
trigger1 = p2bodydist X = [10,70]
trigger1 = p2bodydist Y = [65,95]
trigger1 = fvar(39)=0
trigger1 = ctrl && (Random<=(var(59)=1)*180+(var(59)=2)*350+(var(59)>2)*500)
trigger2 = enemynear(var(44)),statetype = A
trigger2 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger2 = vel Y >= -1
trigger2 = p2bodydist X = [0,60]
trigger2 = p2bodydist Y = [-40,40]
trigger2 = fvar(39)=0
trigger2 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = ctrl && (Random<=(var(59)=1)*100+(var(59)=2)*180+(var(59)>2)*250)
value = 625

[state -3, 垂直空C]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
triggerall = Vel X = 0
TriggerAll = RoundState = 2
triggerall = stateno != 610
triggerall = enemynear(var(44)),statetype != L
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
triggerall = Ctrl
trigger1 = var(57)=0
trigger1 = fvar(39)=0
trigger1 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger1 = p2bodydist X=[-5,85]
trigger1 = enemynear(var(44)),statetype = A
trigger1 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||enemynear(var(44)),stateno = [150,159]
trigger1 = ((p2bodydist Y=[-50,-30])&&(vel Y<0))||((p2bodydist Y=[30,60])&&(vel Y>0))||((p2bodydist Y=[-30,30])&&(vel Y=0))
trigger1 = (Random<=(var(59)=1)*150+(var(59)=2)*400+(var(59)>2)*700)
trigger2 = p2bodydist X=[-5,85]
trigger2 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger2 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||enemynear(var(44)),stateno = [150,159]
trigger2 = ((p2bodydist Y<=60)&&(vel Y>0))
trigger2 = (Random<=(var(59)=1)*150+(var(59)=2)*400+(var(59)>2)*700)
value = 620

;===========================================================================

[state -3, 地上投げ]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
TriggerAll = (enemynear(var(44)),statetype = S) || (enemynear(var(44)),statetype = C)
TriggerAll = ((ctrl)||(stateno=19))
triggerall = enemynear(var(44)),statetype != L
triggerall = p2bodydist X < 18
triggerall = p2bodydist X >= -5
triggerall = enemynear(var(44)),alive
Triggerall = enemynear(var(44)),MoveType != H
triggerall = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
TriggerAll = RoundState = 2
triggerall = prevstateno != 800
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = (Random<=(var(59)=1)*50+(var(59)=2)*90+(var(59)=3)*120+(var(59)>3)*800)
trigger1 = fvar(39)=0
trigger2 = var(59)=[4,5]
Trigger2 = (enemynear(var(44)),StateNo=[120,159])
trigger2 = fvar(39)=0
trigger2 = (Random<=(var(59)=4)*800)||(var(59)>4)||(prevstateno=52)||(prevstateno=1301)
value = 800

[state -3, 空中投げ]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
triggerall = (StateType = A)
trigger1 = enemynear(var(44)),vel X>=0
trigger1 = Ctrl && fvar(39)=0
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype != H
trigger1 = p2bodydist y+(vel y!=0)*(vel y+Const(MoveMent.Yaccel)*2)*3+(enemynear(var(44)),vel y!=0)*(enemynear(var(44)),vel y+enemynear(var(44)),Const(MoveMent.Yaccel)*2)*3=[-70,-30]
trigger1 = p2bodydist X-vel X*3-enemynear(var(44)),vel X*3 = [-10,40]
trigger1 = (Random<=(var(59)=1)*50+(var(59)=2)*120+(var(59)=3)*200+(var(59)=4)*600+(var(59)=5)*900)
trigger2 = Ctrl
trigger2 = var(57)=20
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = p2bodydist Y = [-30,10]
trigger2 = p2bodydist X = [-10,35]
value = 850

;===========================================================================

[state -3, 空中攻性防禦]
type = ChangeState
triggerall = (var(59)>0)&&(var(48)>0)&&(floor(var(40)%10/1)<=1)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (StateType = A)
triggerall = var(57) = 0
trigger1 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger1 = enemynear(var(44)),movetype = A
trigger1 = ((ctrl)||(stateno=19))&&(stateno!=[150,159])&&(stateno !=[3000,3029])&&(prevstateno !=[3000,3029])||(stateno=3004)||(stateno=3014)||(stateno=3024)
trigger1 = P2BodyDist X = [-10,50]
trigger1 = p2dist X >= 0
trigger1 = enemynear(var(44)),AnimTime <= -3
trigger1 = (enemynear(var(44)),Time>=(22-(var(59)+var(48))*2))||(var(59)>4)||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
trigger1 = !enemynear(var(44)),movecontact
trigger1 = ((vel Y>0)&&(P2BodyDist Y = [20,60]))||((vel Y<=0)&&(P2BodyDist Y = [-50,0]))
trigger1 = (random<=var(59)*((var(48)>3)+(var(48)>4)+1)*24)||(((backedgebodydist<=20)||(var(49)%10=1))&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*36))||(((life<=300)||(var(59)>4)||(var(49)%10=2))&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*42))
trigger2 = var(48)=[1,2]
trigger2 = enemynear(var(44)),statetype != L
trigger2 = p2bodydist X = [-20,60]
trigger2 = ((ctrl)||(stateno=19))
trigger2 = random <= 5-var(48)*2
trigger3 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger3 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger3 = enemynear(var(44)),movetype = A
trigger3 = (stateno=3004)||(stateno=3014)||(stateno=3024)
trigger3 = enemynear(var(44)),AnimTime <= -3
trigger3 = P2BodyDist X = [-10,75]
trigger3 = p2dist X >= 0
trigger3 = ((vel Y>0)&&(P2BodyDist Y = [20,60]))||((vel Y<=0)&&(P2BodyDist Y = [-50,0]))
trigger3 = random <= var(59)*var(48)*30
trigger4 = floor((var(49)%100)/10)>2
trigger4 = sysvar(1)=1
trigger4 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger4 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger4 = enemynear(var(44)),movetype = A
trigger4 = ((ctrl)||(stateno=19))&&(stateno!=[150,159])&&(stateno !=[3000,3029])&&(prevstateno !=[3000,3029])||(stateno=3004)||(stateno=3014)||(stateno=3024)
trigger4 = P2BodyDist X = [51,110]
trigger4 = p2dist X >= 0
trigger4 = enemynear(var(44)),AnimTime <= -3
trigger4 = enemynear(var(44)),statetype=A
trigger4 = enemynear(var(44)),Time=[2,10]
trigger4 = (enemynear(var(44)),pos Y+(enemynear(var(44)),Vel Y*3+enemynear(var(44)),const(movement.yaccel)*6)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))<0
trigger4 = (random<=var(59)*100)||(((backedgebodydist<=20)||(var(49)%10=1))&&(random<=var(59)*150))||(((life<=300)||(var(59)>4)||(var(49)%10=2))&&(random<=var(59)*200))
trigger5 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger5 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger5 = enemynear(var(44)),movetype = A
trigger5 = ((ctrl)||(stateno=19))&&(stateno!=[150,159])&&(stateno !=[3000,3029])&&(prevstateno !=[3000,3029])||(stateno=3004)||(stateno=3014)||(stateno=3024)
trigger5 = P2BodyDist X = [-10,50]
trigger5 = p2dist X >= 0
trigger5 = enemynear(var(44)),AnimTime <= -3
trigger5 = (enemynear(var(44)),Time>=(22-(var(59)+var(48))*2))||(var(59)>4)||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
trigger5 = !enemynear(var(44)),movecontact
trigger5 = ((vel Y>0)&&(P2BodyDist Y = [20,60]))||((vel Y<=0)&&(P2BodyDist Y = [-50,0]))
trigger5 = (floor((var(49)%100)/10))&&((random<=var(59)*100)||(((backedgebodydist<=20)||(var(49)%10=1))&&(random<=var(59)*150))||(((life<=300)||(var(59)>4)||(var(49)%10=2))&&(random<=var(59)*200)))
value = 3020

[state -3, 空中攻性防禦]
type = ChangeState
triggerall = (var(59)>0)&&(var(48)>0)&&(var(38)=0)&&(floor(var(40)%100/10)<=3)
triggerall = numhelper(50000)
triggerall = !ishelper
triggerall = ((ctrl)||(stateno=19))
TriggerAll = RoundState = 2
triggerall = (StateType = A)
triggerall = var(57) = 0
triggerall = (random<=(var(59)+var(48))*30)
trigger1 = playerIDexist(helper(50000),var(3))
trigger1 = (playerID(helper(50000),var(3)),hitdefattr=SCA,AP)
trigger1 = (!(playerID(helper(50000),var(3)),movecontact))&&(!(playerID(helper(50000),var(3)),movereversed))
trigger1 = (playerID(helper(50000),var(3)),pos X-pos X)*(ifelse(playerID(helper(50000),var(3)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(3)),vel X)*5)]
trigger1 = playerID(helper(50000),var(3)),vel X>0
trigger1 = 1||var(40):=var(40)+10
trigger2 = playerIDexist(helper(50000),var(4))
trigger2 = (playerID(helper(50000),var(4)),hitdefattr=SCA,AP)
trigger2 = (!(playerID(helper(50000),var(4)),movecontact))&&(!(playerID(helper(50000),var(4)),movereversed))
trigger2 = (playerID(helper(50000),var(4)),pos X-pos X)*(ifelse(playerID(helper(50000),var(4)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(4)),vel X)*5)]
trigger2 = playerID(helper(50000),var(4)),vel X>0
trigger2 = 1||var(40):=var(40)+10
trigger3 = playerIDexist(helper(50000),var(5))
trigger3 = (playerID(helper(50000),var(5)),hitdefattr=SCA,AP)
trigger3 = (!(playerID(helper(50000),var(5)),movecontact))&&(!(playerID(helper(50000),var(5)),movereversed))
trigger3 = (playerID(helper(50000),var(5)),pos X-pos X)*(ifelse(playerID(helper(50000),var(5)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(5)),vel X)*5)]
trigger3 = playerID(helper(50000),var(5)),vel X>0
trigger3 = 1||var(40):=var(40)+10
trigger4 = playerIDexist(helper(50000),var(6))
trigger4 = (playerID(helper(50000),var(6)),hitdefattr=SCA,AP)
trigger4 = (!(playerID(helper(50000),var(6)),movecontact))&&(!(playerID(helper(50000),var(6)),movereversed))
trigger4 = (playerID(helper(50000),var(6)),pos X-pos X)*(ifelse(playerID(helper(50000),var(6)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(6)),vel X)*5)]
trigger4 = playerID(helper(50000),var(6)),vel X>0
trigger4 = 1||var(40):=var(40)+10
trigger5 = playerIDexist(helper(50000),var(7))
trigger5 = (playerID(helper(50000),var(7)),hitdefattr=SCA,AP)
trigger5 = (!(playerID(helper(50000),var(7)),movecontact))&&(!(playerID(helper(50000),var(7)),movereversed))
trigger5 = (playerID(helper(50000),var(7)),pos X-pos X)*(ifelse(playerID(helper(50000),var(7)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(7)),vel X)*5)]
trigger5 = playerID(helper(50000),var(7)),vel X>0
trigger5 = 1||var(40):=var(40)+10
trigger6 = playerIDexist(helper(50000),var(8))
trigger6 = (playerID(helper(50000),var(8)),hitdefattr=SCA,AP)
trigger6 = (!(playerID(helper(50000),var(8)),movecontact))&&(!(playerID(helper(50000),var(8)),movereversed))
trigger6 = (playerID(helper(50000),var(8)),pos X-pos X)*(ifelse(playerID(helper(50000),var(8)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(8)),vel X)*5)]
trigger6 = playerID(helper(50000),var(8)),vel X>0
trigger6 = 1||var(40):=var(40)+10
trigger7 = playerIDexist(helper(50000),var(9))
trigger7 = (playerID(helper(50000),var(9)),hitdefattr=SCA,AP)
trigger7 = (!(playerID(helper(50000),var(9)),movecontact))&&(!(playerID(helper(50000),var(9)),movereversed))
trigger7 = (playerID(helper(50000),var(9)),pos X-pos X)*(ifelse(playerID(helper(50000),var(9)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(9)),vel X)*5)]
trigger7 = playerID(helper(50000),var(9)),vel X>0
trigger7 = 1||var(40):=var(40)+10
trigger8 = playerIDexist(helper(50000),var(10))
trigger8 = (playerID(helper(50000),var(10)),hitdefattr=SCA,AP)
trigger8 = (!(playerID(helper(50000),var(10)),movecontact))&&(!(playerID(helper(50000),var(10)),movereversed))
trigger8 = (playerID(helper(50000),var(10)),pos X-pos X)*(ifelse(playerID(helper(50000),var(10)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(10)),vel X)*5)]
trigger8 = playerID(helper(50000),var(10)),vel X>0
trigger8 = 1||var(40):=var(40)+10
trigger9 = playerIDexist(helper(50000),var(11))
trigger9 = (playerID(helper(50000),var(11)),hitdefattr=SCA,AP)
trigger9 = (!(playerID(helper(50000),var(11)),movecontact))&&(!(playerID(helper(50000),var(11)),movereversed))
trigger9 = (playerID(helper(50000),var(11)),pos X-pos X)*(ifelse(playerID(helper(50000),var(11)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(11)),vel X)*5)]
trigger9 = playerID(helper(50000),var(11)),vel X>0
trigger9 = 1||var(40):=var(40)+10
trigger10 = playerIDexist(helper(50000),var(12))
trigger10 = (playerID(helper(50000),var(12)),hitdefattr=SCA,AP)
trigger10 = (!(playerID(helper(50000),var(12)),movecontact))&&(!(playerID(helper(50000),var(12)),movereversed))
trigger10 = (playerID(helper(50000),var(12)),pos X-pos X)*(ifelse(playerID(helper(50000),var(12)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(12)),vel X)*5)]
trigger10 = playerID(helper(50000),var(12)),vel X>0
trigger10 = 1||var(40):=var(40)+10
trigger11 = playerIDexist(helper(50000),var(13))
trigger11 = (playerID(helper(50000),var(13)),hitdefattr=SCA,AP)
trigger11 = (!(playerID(helper(50000),var(13)),movecontact))&&(!(playerID(helper(50000),var(13)),movereversed))
trigger11 = (playerID(helper(50000),var(13)),pos X-pos X)*(ifelse(playerID(helper(50000),var(13)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(13)),vel X)*5)]
trigger11 = playerID(helper(50000),var(13)),vel X>0
trigger11 = 1||var(40):=var(40)+10
trigger12 = playerIDexist(helper(50000),var(14))
trigger12 = (playerID(helper(50000),var(14)),hitdefattr=SCA,AP)
trigger12 = (!(playerID(helper(50000),var(14)),movecontact))&&(!(playerID(helper(50000),var(14)),movereversed))
trigger12 = (playerID(helper(50000),var(14)),pos X-pos X)*(ifelse(playerID(helper(50000),var(14)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(14)),vel X)*5)]
trigger12 = playerID(helper(50000),var(14)),vel X>0
trigger12 = 1||var(40):=var(40)+10
trigger13 = playerIDexist(helper(50000),var(15))
trigger13 = (playerID(helper(50000),var(15)),hitdefattr=SCA,AP)
trigger13 = (!(playerID(helper(50000),var(15)),movecontact))&&(!(playerID(helper(50000),var(15)),movereversed))
trigger13 = (playerID(helper(50000),var(15)),pos X-pos X)*(ifelse(playerID(helper(50000),var(15)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(15)),vel X)*5)]
trigger13 = playerID(helper(50000),var(15)),vel X>0
trigger13 = 1||var(40):=var(40)+10
trigger14 = playerIDexist(helper(50000),var(16))
trigger14 = (playerID(helper(50000),var(16)),hitdefattr=SCA,AP)
trigger14 = (!(playerID(helper(50000),var(16)),movecontact))&&(!(playerID(helper(50000),var(16)),movereversed))
trigger14 = (playerID(helper(50000),var(16)),pos X-pos X)*(ifelse(playerID(helper(50000),var(16)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(16)),vel X)*5)]
trigger14 = playerID(helper(50000),var(16)),vel X>0
trigger14 = 1||var(40):=var(40)+10
trigger15 = playerIDexist(helper(50000),var(17))
trigger15 = (playerID(helper(50000),var(17)),hitdefattr=SCA,AP)
trigger15 = (!(playerID(helper(50000),var(17)),movecontact))&&(!(playerID(helper(50000),var(17)),movereversed))
trigger15 = (playerID(helper(50000),var(17)),pos X-pos X)*(ifelse(playerID(helper(50000),var(17)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(17)),vel X)*5)]
trigger15 = playerID(helper(50000),var(17)),vel X>0
trigger15 = 1||var(40):=var(40)+10
trigger16 = playerIDexist(helper(50000),var(18))
trigger16 = (playerID(helper(50000),var(18)),hitdefattr=SCA,AP)
trigger16 = (!(playerID(helper(50000),var(18)),movecontact))&&(!(playerID(helper(50000),var(18)),movereversed))
trigger16 = (playerID(helper(50000),var(18)),pos X-pos X)*(ifelse(playerID(helper(50000),var(18)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(18)),vel X)*5)]
trigger16 = playerID(helper(50000),var(18)),vel X>0
trigger16 = 1||var(40):=var(40)+10
trigger17 = playerIDexist(helper(50000),var(19))
trigger17 = (playerID(helper(50000),var(19)),hitdefattr=SCA,AP)
trigger17 = (!(playerID(helper(50000),var(19)),movecontact))&&(!(playerID(helper(50000),var(19)),movereversed))
trigger17 = (playerID(helper(50000),var(19)),pos X-pos X)*(ifelse(playerID(helper(50000),var(19)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(19)),vel X)*5)]
trigger17 = playerID(helper(50000),var(19)),vel X>0
trigger17 = 1||var(40):=var(40)+10
trigger18 = playerIDexist(helper(50000),var(20))
trigger18 = (playerID(helper(50000),var(20)),hitdefattr=SCA,AP)
trigger18 = (!(playerID(helper(50000),var(20)),movecontact))&&(!(playerID(helper(50000),var(20)),movereversed))
trigger18 = (playerID(helper(50000),var(20)),pos X-pos X)*(ifelse(playerID(helper(50000),var(20)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(20)),vel X)*5)]
trigger18 = playerID(helper(50000),var(20)),vel X>0
trigger18 = 1||var(40):=var(40)+10
trigger19 = playerIDexist(helper(50000),var(21))
trigger19 = (playerID(helper(50000),var(21)),hitdefattr=SCA,AP)
trigger19 = (!(playerID(helper(50000),var(21)),movecontact))&&(!(playerID(helper(50000),var(21)),movereversed))
trigger19 = (playerID(helper(50000),var(21)),pos X-pos X)*(ifelse(playerID(helper(50000),var(21)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(21)),vel X)*5)]
trigger19 = playerID(helper(50000),var(21)),vel X>0
trigger19 = 1||var(40):=var(40)+10
trigger20 = playerIDexist(helper(50000),var(22))
trigger20 = (playerID(helper(50000),var(22)),hitdefattr=SCA,AP)
trigger20 = (!(playerID(helper(50000),var(22)),movecontact))&&(!(playerID(helper(50000),var(22)),movereversed))
trigger20 = (playerID(helper(50000),var(22)),pos X-pos X)*(ifelse(playerID(helper(50000),var(22)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(22)),vel X)*5)]
trigger20 = playerID(helper(50000),var(22)),vel X>0
trigger20 = 1||var(40):=var(40)+10
value = 3020

[state -3, 屈攻性防禦]
type = ChangeState
triggerall = (var(59)>0)&&(var(48)>0)&&(floor(var(40)%10/1)<=1)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (StateType != A)
triggerall = var(57) = 0
trigger1 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger1 = enemynear(var(44)),movetype = A
trigger1 = ((ctrl)||(stateno=19))&&(stateno!=[150,159])&&(stateno !=[3000,3029])&&(prevstateno !=[3000,3029])||(stateno=3004)||(stateno=3014)||(stateno=3024)
trigger1 = enemynear(var(44)),statetype = C
trigger1 = (enemynear(var(44)),Time>=(22-(var(59)+var(48))*2))||(var(59)>4)||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
trigger1 = !enemynear(var(44)),movecontact
trigger1 = enemynear(var(44)),AnimTime <= -3
trigger1 = P2BodyDist X = [-10,75]
trigger1 = !P2BodyDist Y
trigger1 = p2dist X >= 0
trigger1 = (random<=var(59)*((var(48)>3)+(var(48)>4)+1)*24)||((backedgebodydist<=20)&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*36))||(((life<=300)||(var(59)>4))&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*42))
trigger2 = var(48)=[1,2]
trigger2 = enemynear(var(44)),statetype != L
trigger2 = p2bodydist X = [-20,60]
trigger2 = ((ctrl)||(stateno=19))
trigger2 = random <= 5-var(48)*2
trigger3 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger3 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger3 = enemynear(var(44)),movetype = A
trigger3 = (stateno=3004)||(stateno=3014)||(stateno=3024)
trigger3 = enemynear(var(44)),statetype = C
trigger3 = enemynear(var(44)),AnimTime <= -3
trigger3 = P2BodyDist X = [-10,75]
trigger3 = p2dist X >= 0
trigger3 = !P2BodyDist Y
trigger3 = random <= var(59)*var(48)*30
value = 3010

[state -3, 地上攻性防禦]
type = ChangeState
triggerall = (var(59)>0)&&(var(48)>0)&&(floor(var(40)%10/1)<=1)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (StateType != A)
triggerall = var(57) = 0
trigger1 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger1 = enemynear(var(44)),movetype = A
trigger1 = ((ctrl)||(stateno=19))&&(stateno!=[150,159])&&(stateno !=[3000,3029])&&(prevstateno !=[3000,3029])||(stateno=3004)||(stateno=3014)||(stateno=3024)
trigger1 = (enemynear(var(44)),statetype = S)||((enemynear(var(44)),statetype=A)&&(enemynear(var(44)),vel Y>-4))
trigger1 = (enemynear(var(44)),Time>=(22-(var(59)+var(48))*2))||(var(59)>4)||(PrevStateNo=[5000,5270])||(PrevStateNo=[150,159])
trigger1 = !enemynear(var(44)),movecontact
trigger1 = enemynear(var(44)),AnimTime <= -3
trigger1 = P2BodyDist X = [-10,65]
trigger1 = P2BodyDist Y = [-80,0]
trigger1 = p2dist X >= 0
trigger1 = (random<=var(59)*((var(48)>3)+(var(48)>4)+1)*24)||((backedgebodydist<=20)&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*36))||(((life<=300)||(var(59)>4))&&(random<=var(59)*((var(48)>3)+(var(48)>4)+1)*42))
trigger2 = var(48)=[1,2]
trigger2 = enemynear(var(44)),statetype != L
trigger2 = p2bodydist X = [-20,60]
trigger2 = ((ctrl)||(stateno=19))
trigger2 = random <= 5-var(48)*2
trigger3 = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger3 = enemynear(var(44)),HitDefAttr = SCA, NA, SA
trigger3 = enemynear(var(44)),movetype = A
trigger3 = (stateno=3004)||(stateno=3014)||(stateno=3024)
trigger3 = (enemynear(var(44)),statetype = S)||((enemynear(var(44)),statetype=A)&&(enemynear(var(44)),vel Y>0))
trigger3 = enemynear(var(44)),AnimTime <= -3
trigger3 = P2BodyDist X = [-10,65]
trigger3 = P2BodyDist Y = [-80,0]
trigger3 = p2dist X >= 0
trigger3 = random <= var(59)*var(48)*30
value = 3000

[state -3, 地上攻性防禦]
type = ChangeState
triggerall = (var(59)>0)&&(var(48)>0)&&(var(38)=0)&&(floor(var(40)%100/10)<=3)
triggerall = numhelper(50000)
triggerall = !ishelper
triggerall = ((ctrl)||(stateno=19))
TriggerAll = RoundState = 2
triggerall = (StateType != A)
triggerall = var(57) = 0
triggerall = (random<=(var(59)+var(48))*30)
trigger1 = playerIDexist(helper(50000),var(3))
trigger1 = (playerID(helper(50000),var(3)),hitdefattr=SCA,AP)
trigger1 = (!(playerID(helper(50000),var(3)),movecontact))&&(!(playerID(helper(50000),var(3)),movereversed))
trigger1 = (playerID(helper(50000),var(3)),pos X-pos X)*(ifelse(playerID(helper(50000),var(3)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(3)),vel X)*5)]
trigger1 = playerID(helper(50000),var(3)),vel X>0
trigger1 = 1||var(40):=var(40)+10
trigger2 = playerIDexist(helper(50000),var(4))
trigger2 = (playerID(helper(50000),var(4)),hitdefattr=SCA,AP)
trigger2 = (!(playerID(helper(50000),var(4)),movecontact))&&(!(playerID(helper(50000),var(4)),movereversed))
trigger2 = (playerID(helper(50000),var(4)),pos X-pos X)*(ifelse(playerID(helper(50000),var(4)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(4)),vel X)*5)]
trigger2 = playerID(helper(50000),var(4)),vel X>0
trigger2 = 1||var(40):=var(40)+10
trigger3 = playerIDexist(helper(50000),var(5))
trigger3 = (playerID(helper(50000),var(5)),hitdefattr=SCA,AP)
trigger3 = (!(playerID(helper(50000),var(5)),movecontact))&&(!(playerID(helper(50000),var(5)),movereversed))
trigger3 = (playerID(helper(50000),var(5)),pos X-pos X)*(ifelse(playerID(helper(50000),var(5)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(5)),vel X)*5)]
trigger3 = playerID(helper(50000),var(5)),vel X>0
trigger3 = 1||var(40):=var(40)+10
trigger4 = playerIDexist(helper(50000),var(6))
trigger4 = (playerID(helper(50000),var(6)),hitdefattr=SCA,AP)
trigger4 = (!(playerID(helper(50000),var(6)),movecontact))&&(!(playerID(helper(50000),var(6)),movereversed))
trigger4 = (playerID(helper(50000),var(6)),pos X-pos X)*(ifelse(playerID(helper(50000),var(6)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(6)),vel X)*5)]
trigger4 = playerID(helper(50000),var(6)),vel X>0
trigger4 = 1||var(40):=var(40)+10
trigger5 = playerIDexist(helper(50000),var(7))
trigger5 = (playerID(helper(50000),var(7)),hitdefattr=SCA,AP)
trigger5 = (!(playerID(helper(50000),var(7)),movecontact))&&(!(playerID(helper(50000),var(7)),movereversed))
trigger5 = (playerID(helper(50000),var(7)),pos X-pos X)*(ifelse(playerID(helper(50000),var(7)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(7)),vel X)*5)]
trigger5 = playerID(helper(50000),var(7)),vel X>0
trigger5 = 1||var(40):=var(40)+10
trigger6 = playerIDexist(helper(50000),var(8))
trigger6 = (playerID(helper(50000),var(8)),hitdefattr=SCA,AP)
trigger6 = (!(playerID(helper(50000),var(8)),movecontact))&&(!(playerID(helper(50000),var(8)),movereversed))
trigger6 = (playerID(helper(50000),var(8)),pos X-pos X)*(ifelse(playerID(helper(50000),var(8)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(8)),vel X)*5)]
trigger6 = playerID(helper(50000),var(8)),vel X>0
trigger6 = 1||var(40):=var(40)+10
trigger7 = playerIDexist(helper(50000),var(9))
trigger7 = (playerID(helper(50000),var(9)),hitdefattr=SCA,AP)
trigger7 = (!(playerID(helper(50000),var(9)),movecontact))&&(!(playerID(helper(50000),var(9)),movereversed))
trigger7 = (playerID(helper(50000),var(9)),pos X-pos X)*(ifelse(playerID(helper(50000),var(9)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(9)),vel X)*5)]
trigger7 = playerID(helper(50000),var(9)),vel X>0
trigger7 = 1||var(40):=var(40)+10
trigger8 = playerIDexist(helper(50000),var(10))
trigger8 = (playerID(helper(50000),var(10)),hitdefattr=SCA,AP)
trigger8 = (!(playerID(helper(50000),var(10)),movecontact))&&(!(playerID(helper(50000),var(10)),movereversed))
trigger8 = (playerID(helper(50000),var(10)),pos X-pos X)*(ifelse(playerID(helper(50000),var(10)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(10)),vel X)*5)]
trigger8 = playerID(helper(50000),var(10)),vel X>0
trigger8 = 1||var(40):=var(40)+10
trigger9 = playerIDexist(helper(50000),var(11))
trigger9 = (playerID(helper(50000),var(11)),hitdefattr=SCA,AP)
trigger9 = (!(playerID(helper(50000),var(11)),movecontact))&&(!(playerID(helper(50000),var(11)),movereversed))
trigger9 = (playerID(helper(50000),var(11)),pos X-pos X)*(ifelse(playerID(helper(50000),var(11)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(11)),vel X)*5)]
trigger9 = playerID(helper(50000),var(11)),vel X>0
trigger9 = 1||var(40):=var(40)+10
trigger10 = playerIDexist(helper(50000),var(12))
trigger10 = (playerID(helper(50000),var(12)),hitdefattr=SCA,AP)
trigger10 = (!(playerID(helper(50000),var(12)),movecontact))&&(!(playerID(helper(50000),var(12)),movereversed))
trigger10 = (playerID(helper(50000),var(12)),pos X-pos X)*(ifelse(playerID(helper(50000),var(12)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(12)),vel X)*5)]
trigger10 = playerID(helper(50000),var(12)),vel X>0
trigger10 = 1||var(40):=var(40)+10
trigger11 = playerIDexist(helper(50000),var(13))
trigger11 = (playerID(helper(50000),var(13)),hitdefattr=SCA,AP)
trigger11 = (!(playerID(helper(50000),var(13)),movecontact))&&(!(playerID(helper(50000),var(13)),movereversed))
trigger11 = (playerID(helper(50000),var(13)),pos X-pos X)*(ifelse(playerID(helper(50000),var(13)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(13)),vel X)*5)]
trigger11 = playerID(helper(50000),var(13)),vel X>0
trigger11 = 1||var(40):=var(40)+10
trigger12 = playerIDexist(helper(50000),var(14))
trigger12 = (playerID(helper(50000),var(14)),hitdefattr=SCA,AP)
trigger12 = (!(playerID(helper(50000),var(14)),movecontact))&&(!(playerID(helper(50000),var(14)),movereversed))
trigger12 = (playerID(helper(50000),var(14)),pos X-pos X)*(ifelse(playerID(helper(50000),var(14)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(14)),vel X)*5)]
trigger12 = playerID(helper(50000),var(14)),vel X>0
trigger12 = 1||var(40):=var(40)+10
trigger13 = playerIDexist(helper(50000),var(15))
trigger13 = (playerID(helper(50000),var(15)),hitdefattr=SCA,AP)
trigger13 = (!(playerID(helper(50000),var(15)),movecontact))&&(!(playerID(helper(50000),var(15)),movereversed))
trigger13 = (playerID(helper(50000),var(15)),pos X-pos X)*(ifelse(playerID(helper(50000),var(15)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(15)),vel X)*5)]
trigger13 = playerID(helper(50000),var(15)),vel X>0
trigger13 = 1||var(40):=var(40)+10
trigger14 = playerIDexist(helper(50000),var(16))
trigger14 = (playerID(helper(50000),var(16)),hitdefattr=SCA,AP)
trigger14 = (!(playerID(helper(50000),var(16)),movecontact))&&(!(playerID(helper(50000),var(16)),movereversed))
trigger14 = (playerID(helper(50000),var(16)),pos X-pos X)*(ifelse(playerID(helper(50000),var(16)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(16)),vel X)*5)]
trigger14 = playerID(helper(50000),var(16)),vel X>0
trigger14 = 1||var(40):=var(40)+10
trigger15 = playerIDexist(helper(50000),var(17))
trigger15 = (playerID(helper(50000),var(17)),hitdefattr=SCA,AP)
trigger15 = (!(playerID(helper(50000),var(17)),movecontact))&&(!(playerID(helper(50000),var(17)),movereversed))
trigger15 = (playerID(helper(50000),var(17)),pos X-pos X)*(ifelse(playerID(helper(50000),var(17)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(17)),vel X)*5)]
trigger15 = playerID(helper(50000),var(17)),vel X>0
trigger15 = 1||var(40):=var(40)+10
trigger16 = playerIDexist(helper(50000),var(18))
trigger16 = (playerID(helper(50000),var(18)),hitdefattr=SCA,AP)
trigger16 = (!(playerID(helper(50000),var(18)),movecontact))&&(!(playerID(helper(50000),var(18)),movereversed))
trigger16 = (playerID(helper(50000),var(18)),pos X-pos X)*(ifelse(playerID(helper(50000),var(18)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(18)),vel X)*5)]
trigger16 = playerID(helper(50000),var(18)),vel X>0
trigger16 = 1||var(40):=var(40)+10
trigger17 = playerIDexist(helper(50000),var(19))
trigger17 = (playerID(helper(50000),var(19)),hitdefattr=SCA,AP)
trigger17 = (!(playerID(helper(50000),var(19)),movecontact))&&(!(playerID(helper(50000),var(19)),movereversed))
trigger17 = (playerID(helper(50000),var(19)),pos X-pos X)*(ifelse(playerID(helper(50000),var(19)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(19)),vel X)*5)]
trigger17 = playerID(helper(50000),var(19)),vel X>0
trigger17 = 1||var(40):=var(40)+10
trigger18 = playerIDexist(helper(50000),var(20))
trigger18 = (playerID(helper(50000),var(20)),hitdefattr=SCA,AP)
trigger18 = (!(playerID(helper(50000),var(20)),movecontact))&&(!(playerID(helper(50000),var(20)),movereversed))
trigger18 = (playerID(helper(50000),var(20)),pos X-pos X)*(ifelse(playerID(helper(50000),var(20)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(20)),vel X)*5)]
trigger18 = playerID(helper(50000),var(20)),vel X>0
trigger18 = 1||var(40):=var(40)+10
trigger19 = playerIDexist(helper(50000),var(21))
trigger19 = (playerID(helper(50000),var(21)),hitdefattr=SCA,AP)
trigger19 = (!(playerID(helper(50000),var(21)),movecontact))&&(!(playerID(helper(50000),var(21)),movereversed))
trigger19 = (playerID(helper(50000),var(21)),pos X-pos X)*(ifelse(playerID(helper(50000),var(21)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(21)),vel X)*5)]
trigger19 = playerID(helper(50000),var(21)),vel X>0
trigger19 = 1||var(40):=var(40)+10
trigger20 = playerIDexist(helper(50000),var(22))
trigger20 = (playerID(helper(50000),var(22)),hitdefattr=SCA,AP)
trigger20 = (!(playerID(helper(50000),var(22)),movecontact))&&(!(playerID(helper(50000),var(22)),movereversed))
trigger20 = (playerID(helper(50000),var(22)),pos X-pos X)*(ifelse(playerID(helper(50000),var(22)),pos X>pos X,1,-1))=[0,(50+(playerID(helper(50000),var(22)),vel X)*5)]
trigger20 = playerID(helper(50000),var(22)),vel X>0
trigger20 = 1||var(40):=var(40)+10
value = 3000

;==============================================================================
; 移動関連
;==============================================================================
;------------------------------------------------------------------------------

[state -3, 受身]
type = ChangeState
triggerall = !ishelper
triggerall = alive
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
trigger1 = stateno = 5100
trigger1 = random < 500
trigger1 = p2bodydist X > 60
trigger1 = backedgebodydist > 20
value = 4000

[state -3, フロントステップ]
Type     = ChangeState
Value    = 99
triggerall = (var(59)>0)
Triggerall = StateType = S
Triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
Triggerall = ((ctrl)||(stateno=19))
triggerall = enemynear(var(44)),statetype != L
triggerall = var(57)=0
triggerall = stateno != [99,101]
triggerall = !ishelper
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = (enemynear(var(44)),MoveType = I)||(enemynear(var(44)),stateno = [120,159])
trigger1 = Random <= 120-60.1*var(52)
Trigger1 = P2BodyDist X >= 180
trigger1 = fvar(35) = 0
Trigger2 = enemynear(var(44)),movetype = H &&(enemynear(var(44)),stateno != [120,159])
trigger2 = Random <= 600-300.1*var(52)
Trigger2 = P2BodyDist X >= 120
trigger2 = fvar(35) = 0

[state -3, バックステップ]
type     = ChangeState
Value    = 105
triggerall = (var(59)>0)
Triggerall = StateType = S
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
triggerall = var(57)=0
Triggerall = enemynear(var(44)),Stateno != [120,159]
Triggerall = ((ctrl)||(stateno=19)) && stateno != 105
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = backedgebodydist > 60
Trigger1 = enemynear(var(44)),MoveType != H
trigger1 = ((((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3))))||(p2bodydist X<=80)
Trigger1 = P2BodyDist X = [60,140]
trigger1 = Random <= 10-5.1*var(52)
trigger1 = fvar(35)=0

[state -3, jump] 
Type     = ChangeState
Value    = 39
Triggerall = (var(59)>0)||(fvar(39)>0)
Triggerall = StateType != A && roundstate = 2
triggerall = !ishelper
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = ((ctrl)||(stateno=19))
trigger1 = prevstateno != 40 && prevstateno != 100
trigger1 = prevstateno != 20 && prevstateno != 52
Trigger1 = (enemynear(var(44)),StateType!=L)||(enemynear(var(44)),MoveType!=H)
Trigger1 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno = [150,159])
Trigger1 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger1 = Random <= 25-10*(var(49)%10)
trigger1 = var(57)=0
trigger1 = fvar(39) = 0
Trigger2 = ((ctrl)||(stateno=19))
Trigger2 = enemynear(var(44)),HitDefAttr=SCA,AT
Trigger2 = Random<=var(59)*180||var(59)>4
Trigger2 = (enemynear(var(44)),Time>=(30-var(59)*8))||((!Time)&&(var(59)=4))||(var(59)=5)
trigger2 = fvar(39) = 0
Trigger3 = ((ctrl)||(stateno=19))
Trigger3 = enemynear(var(44)),HitDefAttr=SCA,AT
Trigger3 = Random<=var(59)*250||var(59)>4
Trigger3 = (enemynear(var(44)),Time>=(30-var(59)*8))||((!Time)&&(var(59)=4))||(var(59)=5)
Trigger3 = (PrevStateNo=[5000,5270])
trigger3 = fvar(39) = 0
Trigger4 = ((ctrl)||(stateno=19))
Trigger4 = enemynear(var(44)),HitDefAttr=SCA,AT
Trigger4 = Random<=var(59)*250||var(59)>4
Trigger4 = (enemynear(var(44)),Time>=(30-var(59)*8))||((!Time)&&(var(59)=4))||(var(59)=5)
Trigger4 = (PrevStateNo=[120,159])
trigger4 = fvar(39) = 0
Trigger5 = ((ctrl)||(stateno=19))
trigger5 = (var(57)=1)||(var(57)=3)||(var(57)=5)||(var(57)=11)||(var(57)=20)||((var(57)=4)&&((power<3000)||((enemynear(var(44)),backedgebodydist<=20)&&(frontedgebodydist<=75))||(var(59)=1)))
trigger5 = enemynear(var(44)),statetype = A
trigger5 = enemynear(var(44)),movetype = H
trigger5 = (enemynear(var(44)),vel Y>=0)||(var(57)=11)||(var(57)=20)
trigger6 = fvar(39)=0
Trigger6 = ((ctrl)||(stateno=19))
trigger6 = p2bodydist X = [-30,30]
Trigger6 = backedgebodydist <= 30
Trigger6 = (enemynear(var(44)),StateType=L)||(enemynear(var(44)),stateno=[5100,5199])
trigger6 = Random <= 800
ctrl = 1

[state -3, Walk] 
type = ChangeState 
value = 19
triggerall = (var(59)>0)
triggerall = !ishelper
Triggerall = StateType != A
triggerall = (var(57)=0)
Triggerall = ((!inguarddist)||((var(59)=1)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = RoundState = 2
triggerall = ctrl && stateno != 19
triggerall = prevstateno != 19
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
Trigger1 = P2BodyDist X > 30
trigger1 = (Random<=(var(59)=1)*60+(var(59)=2)*90+(var(59)>2)*120)
Trigger1 = (enemynear(var(44)),MoveType = I)||(teammode=simul)||(enemynear(var(44)),stateno = [150,159])
Trigger1 = (enemynear(var(44)),StateType != L)
Trigger2 = P2BodyDist X = [0,50)
Trigger2 = enemynear(var(44)),StateType = L
trigger2 = (Random<=(var(59)=1)*180+(var(59)=2)*300+(var(59)>2)*500)
trigger2 = fvar(35)=0
Trigger2 = backedgebodydist > 60
trigger2 = enemynear(var(44)),vel X<=0
Trigger3 = enemynear(var(44)),movetype = H &&(enemynear(var(44)),stateno != [120,159])
trigger3 = (Random<=(var(59)=1)*200+(var(59)=2)*450+(var(59)>2)*600)
Trigger3 = P2BodyDist X < 120
trigger3 = fvar(35) = 0

[state -3, guard]
Type = ChangeState
Value = 120
Triggerall=var(59)>0
TriggerAll=StateNo!=[120,155]
TriggerAll=((ctrl)||(stateno=19))
triggerall=!ishelper
Triggerall=roundstate = 2
trigger1 = inguarddist
Trigger1 = (Random<=(var(59)=1)*200+(var(59)=2)*350+(var(59)=3)*500)||var(59)>3
trigger2 = inguarddist
Trigger2 = P2BodyDist X>90||enemynear(var(44)),Time>40
Trigger2 = (Random<=(var(59)=1)*550+(var(59)=2)*800)||var(59)>2
trigger3 = (facing*enemynear(var(44)),facing)>0
trigger3 = enemynear(var(44)),movetype = A
trigger3 = enemynear(var(44)),hitdefattr = A,AA
trigger3 = p2dist X = [-70,70]
Trigger3 = (Random<=((var(59)=2)*100+(var(59)=3)*250+(var(59)=4)*500)*(1+(var(37)/1800)))||var(59)=5
trigger4 = helper(50000),inguarddist
Trigger4 = (Random<=(var(59)=1)*150+(var(59)=2)*500+(var(59)>2)*900)||var(59)=5

;===========================================================================

[state -3, 瓦割リ]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType = A)
TriggerAll = RoundState = 2
trigger1 = ctrl && stateno = 852
trigger1 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul)) && enemynear(var(44)),statetype = L
trigger1 = enemynear(var(44)),vel X = 0 && enemynear(var(44)),vel Y = 0
trigger1 = (Random<=(var(59)=1)*200+(var(59)=2)*400+(var(59)=3)*500+(var(59)>3)*100)||fvar(39)>0
value = 1020

[state -3, 顎割リ]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = var(57) = 0
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = stateno=215||((stateno=210+(statetype=C)*200)*(p2bodydist X<=25))||stateno=220
trigger1 = movehit && ((p2bodydist X <=75)||((power>=3000)&&((var(59)>1)||(fvar(39)>0))&&(var(51)=[1,2])))
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(57) = 0
trigger2 = var(17) = 1
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = stateno = 410
trigger2 = (((var(59)>1)&&(prevstateno=[400,401]))||(var(59)>2)||(fvar(39)>0))&&(((var(51)=[1,2])&&(power>=3000))||(enemynear(var(44)),const(size.head.pos.Y)>-35))
trigger2 = movehit && ((p2bodydist X>73)||(enemynear(var(44)),const(size.head.pos.Y)>-35))
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1010

[state -3, 兜割リ]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (StateType != A)
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = var(17)=1
trigger1 = (((p2bodydist X>=40)&&(stateno=215+(statetype=C)*195)&&(time=[11,12]))||((p2bodydist X>=30)&&(stateno=400)&&(time=[9,10]))||(stateno=220))&&(moveguarded)&&(var(59)>4)
trigger1 = (Random<=(var(59)=1)*60+(var(59)=2)*100+(var(59)=3)*170+(var(59)>3)*120)||fvar(39)>0
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = (enemynear(var(44)),stateno=[120,159])&&enemynear(var(44)),movetype=H
trigger2 = ((ctrl)||(stateno=19))&&prevstateno=52
trigger2 = (var(59)=[1,3])&&(var(41)=0)
trigger2 = (Random<=(var(59)=1)*60+(var(59)=2)*100+(var(59)=3)*120)
value = 1000

[state -3, 立遠C]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = p2bodydist x > 25
Triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = !ishelper
trigger1 = power < 1000
trigger1 = enemynear(var(44)),statetype = A
trigger1 = enemynear(var(44)),movetype = H
trigger1 = var(57)=7
trigger1 = var(17)=1
trigger1 = ((stateno = 215)||((stateno=210)&&(var(47)=[3,4]))) && movehit
trigger2 = ((ctrl)||(stateno=19))
trigger2 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = enemynear(var(44)),statetype = A
trigger2 = ((var(59)=[1,3])&&(P2BodyDist X=[26,70]))||((var(59)>3)&&((P2BodyDist X-(enemynear(var(44)),vel X)*8=[5,42])))
Trigger2 = (var(59)!=[1,3])||((P2BodyDist Y = [-120,-60])&&(enemynear(var(44)),vel Y>=0))||((P2BodyDist Y = [-80,-40])&&(enemynear(var(44)),vel Y<0))
trigger2 = (var(59)<4)||((P2BodyDist Y+(enemynear(var(44)),Vel Y*8+enemynear(var(44)),const(movement.yaccel)*28)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-80,-20])
trigger2 = (enemynear(var(44)),vel X>0)
trigger2 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))||(enemynear(var(44)),stateno=[150,159])
trigger2 = (Random<=(var(59)=1)*20+(var(59)=2)*50+(var(59)>2)*80)||fvar(39)>0
trigger3 = power < 1000
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = var(57)=6||var(57)=16
trigger3 = ((stateno = 215)||((stateno=210)&&(var(47)=[3,4]))) && movehit
trigger3 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger4 = var(17) = 1
trigger4 = power < 1000
trigger4 = enemynear(var(44)),statetype = A
trigger4 = enemynear(var(44)),movetype = H
trigger4 = (var(57)= 13)
trigger4 = stateno = 210 && movehit
trigger4 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger5 = var(17) = 1
trigger5 = enemynear(var(44)),statetype = A
trigger5 = enemynear(var(44)),movetype = H
trigger5 = var(57)=0||var(57)=14
trigger5 = stateno = 210
trigger5 = ((var(51)=0)&&(movecontact))||((var(51)=[1,2])&&(power<3000)&&(movehit))
trigger6 = enemynear(var(44)),statetype = A
trigger6 = enemynear(var(44)),movetype = H
trigger6 = var(57)=8
trigger6 = ((ctrl)||(stateno=19)) && p2bodydist Y = [-155,-120]
value = 225

[state -3, 屈B]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
Triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),statetype != L
triggerall = ((facing*enemynear(var(44)),facing)<=0)||enemynear(var(44)),movetype=H
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = ((stateno=[200,201])&&((random<=550)||(enemynear(var(44)),const(size.head.pos.Y)>-35)||(p2bodydist X=[16,25])))||stateno = 401||((stateno = 400)&&((p2bodydist X=[11,30])||(enemynear(var(44)),const(size.head.pos.Y)>-35)))
trigger1 = movecontact
trigger1 = movehit||var(59)>4
trigger2 = ((ctrl)||(stateno=19))
trigger2 = ((random<=var(59)*320)||(var(59)>3))
trigger2 = (p2bodydist X = [26,70])
trigger2 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger2 = enemynear(var(44)),AnimTime <= -7
trigger2 = enemynear(var(44)),MoveType = I
trigger2 = (enemynear(var(44)),stateno = [200,649])
Trigger2 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = fvar(39)=0
trigger3 = ((ctrl)||(stateno=19))
trigger3 = ((random<=var(59)*320)||(var(59)>3))
trigger3 = (p2bodydist X = [26,70])
trigger3 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger3 = enemynear(var(44)),AnimTime <= -7
trigger3 = enemynear(var(44)),MoveType = I
Trigger3 = enemynear(var(44)),StateType = A
Trigger3 = !enemynear(var(44)),Ctrl
Trigger3 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger3 = fvar(39)=0
trigger3 = enemynear(var(44)),Stateno != [150,159]
trigger4 = enemynear(var(44)),Stateno != [150,159]
Trigger4 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul))
trigger4 = ((ctrl)||(stateno=19)) && (enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C) && (p2bodydist X = [31,65])
Trigger4 = (Random<=(var(59)=1)*20+(var(59)=2)*50+(var(59)=3)*55+(var(59)>3)*105)||fvar(39)>0
Trigger4 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger4 = fvar(39)=0
value = 410

[state -3, 立遠B]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
Triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
TriggerAll = RoundState = 2
triggerall = ((facing*enemynear(var(44)),facing)<=0)||enemynear(var(44)),movetype=H
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = p2bodydist x > 25
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = (stateno = 200)||(stateno = 201)||(stateno = 210)||((stateno=410)&&(p2bodydist X<=47))||((stateno=400)&&(p2bodydist X>30))
trigger1 = movecontact
trigger1 = enemynear(var(44)),const(size.head.pos.Y)<=-35
trigger1 = movehit||var(59)>4
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(17)=1)||(ctrl)||(stateno=19)
trigger2 = (var(57)=[6,7])||(var(57)=16)
trigger2 = frontedgebodydist<=150
trigger2 = enemynear(var(44)),backedgebodydist<=20
trigger2 = (ctrl)||(stateno=19)||(((((stateno=200)||(stateno=400))&&(p2bodydist X>25))||(stateno=210))&&(movehit))
Trigger2 = (P2BodyDist X+(enemynear(var(44)),Vel X*7)*(enemynear(var(44)),backedgebodydist>20))=[-20,75]
Trigger2 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*7+0.5*21)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-20,20]
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = (var(57)=9)
trigger3 = ((ctrl)||(stateno=19))
trigger4 = enemynear(var(44)),Stateno != [150,159]
Trigger4 = ((enemynear(var(44)),MoveType!=H)||(teammode=simul)) && enemynear(var(44)),StateType != L
trigger4 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger4 = ((ctrl)||(stateno=19)) && (p2bodydist Y >= -25) && (p2bodydist X = [31,72])
trigger4 = enemynear(var(44)),const(size.head.pos.Y)<=-35
Trigger4 = (Random<=(var(59)=1)*18+(var(59)=2)*40+(var(59)=3)*45+(var(59)>3)*90)||fvar(39)>0
Trigger4 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger4 = fvar(39)=0
Trigger5 = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger5 = enemynear(var(44)),movetype = H && enemynear(var(44)),stateno != [120,159]
trigger5 = enemynear(var(44)),statetype = S || enemynear(var(44)),statetype = C
trigger5 = ((ctrl)||(stateno=19)) && p2bodydist X = [36,70]
trigger6 = var(17)=1
trigger6 = frontedgebodydist<=150
trigger6 = enemynear(var(44)),backedgebodydist<=20
trigger6 = (var(57) = [12,13])||(var(57)=15)
Trigger6 = (P2BodyDist X+(enemynear(var(44)),Vel X*7)*(enemynear(var(44)),backedgebodydist>20))=[-20,75]
Trigger6 = (P2BodyDist Y+(enemynear(var(44)),Vel Y*7+0.5*21)*(enemynear(var(44)),StateType=A&&enemynear(var(44)),Vel Y!=0))=[-20,20]
trigger6 = (((stateno=200||stateno=400))&&(movehit))||((ctrl)||(stateno=19))
trigger6 = enemynear(var(44)),statetype = A
trigger6 = enemynear(var(44)),movetype = H
trigger7 = ((ctrl)||(stateno=19))
trigger7 = enemynear(var(44)),statetype = A
trigger7 = enemynear(var(44)),movetype = H
trigger7 = (var(57)=21)
value = 215

[state -3, 立近B]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = p2bodydist x <= 25
trigger1 = var(17) = 1
trigger1 = ((stateno = 201)&&(enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C))||((stateno = 200)&&(((enemynear(var(44)),statetype=A))||(p2bodydist X=[13,25])))
trigger1 = movecontact
trigger1 = p2bodydist X=[-25,15]
trigger1 = movehit||var(59)>4
trigger1 = var(57) = 0
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = (var(57)=[6,8])||(var(57)=16)
trigger2 = var(17) = 1
trigger2 = ((stateno = 200)||(stateno = 400)) && movehit
trigger3 = enemynear(var(44)),statetype = A
trigger3 = enemynear(var(44)),movetype = H
trigger3 = (var(57)=9)
trigger3 = ((ctrl)||(stateno=19))
trigger4 = var(17)=1
trigger4 = (var(57) = [12,13])||(var(57)=15)
trigger4 = ((stateno=200)||(stateno=400)) && movehit
trigger4 = enemynear(var(44)),statetype = A
trigger4 = enemynear(var(44)),movetype = H
trigger5 = ((ctrl)||(stateno=19))
trigger5 = enemynear(var(44)),statetype = A
trigger5 = enemynear(var(44)),movetype = H
trigger5 = (var(57)=21)
value = 210

[state -3, 空中C電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = !ishelper
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),numproj=0
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = ctrl
trigger1 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger1 = ((p2bodydist X = [80,130])&&(random<=(var(59)*12-(var(59)*var(53)*4.01))))
trigger1 = p2bodydist Y = [70,120]
trigger1 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger1 = fvar(39)=0
value = 1160

[state -3, 空中B電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = !ishelper
triggerall = enemynear(var(44)),numproj=0
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = ctrl
trigger1 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger1 = ((p2bodydist X = [80,130])&&(random<=(var(59)*12-(var(59)*var(53)*4.01))))
trigger1 = p2bodydist Y = [70,120]
trigger1 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger1 = fvar(39)=0
trigger2 = ctrl
trigger2 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger2 = vel X=0 && Vel Y>0
trigger2 = p2bodydist X = [0,69]
trigger2 = ((enemynear(var(44)),movetype!=A)||((var(59)=[1,3])&&(enemynear(var(44)),time<=12-var(59)*3)))
trigger2 = fvar(39)=0
trigger2 = (Random<=(var(59)=1)*200+(var(59)=2)*500+(var(59)>2)*700)||fvar(39)>0
value = 1150

[state -3, 空中A電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
TriggerAll = RoundState = 2
triggerall = enemynear(var(44)),numproj=0
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = !ishelper
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = (stateno = [610,615]) && moveguarded
trigger1 = var(57)=0
trigger1 = var(17) = 1
trigger1 = p2bodydist X >= 0
trigger1 = p2bodydist Y > 20
trigger1 = enemynear(var(44)),statetype = A||(p2bodydist Y>70)
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1140

[state -3, C電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = (StateType != A)
TriggerAll = RoundState = 2
triggerall = enemynear(var(44)),statetype != L
triggerall = enemynear(var(44)),numproj=0
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = NumProjID(1200) = 0
trigger1 = fvar(39)=0
trigger1 = ((ctrl)||(stateno=19))
trigger1 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger1 = ((p2bodydist X = [150,199])&&(random <= var(59)-(var(59)*var(53)/2.99)))||((p2bodydist X = [200,270])&&(random <= var(59)*2-(var(59)*var(53)*0.67)))
trigger1 = enemynear(var(44)),vel X <= 0
trigger2 = enemynear(var(44)),statetype = A
trigger2 = enemynear(var(44)),movetype = H
trigger2 = ((ctrl)||(stateno=19))
trigger2 = (var(57)=23)
trigger2 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = var(57):=0||1
value = 1120

[state -3, B電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),numproj=0
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
triggerall = NumProjID(1200) = 0
trigger1 = fvar(39)=0
trigger1 = ((ctrl)||(stateno=19))
trigger1 = enemynear(var(44)),statetype = S||enemynear(var(44)),statetype = C
trigger1 = ((p2bodydist X = [150,199])&&(random <= var(59)-(var(59)*var(53)/2.99)))||((p2bodydist X = [200,270])&&(random <= var(59)*2-(var(59)*var(53)*0.67)))
trigger1 = enemynear(var(44)),vel X <= 0
value = 1110

[state -3, A電光弾]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
triggerall = enemynear(var(44)),numproj=0
triggerall = (((!inguarddist)&&(!helper(50000),inguarddist))||((var(59)=[1,3])&&(p2bodydist X<=120)&&(enemynear(var(44)),time<=12-var(59)*3)))
triggerall = enemynear(var(44)),alive
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
triggerall = NumProjID(1200) = 0
trigger1 = enemynear(var(44)),statetype = L
trigger1 = enemynear(var(44)),vel X <= 0
trigger1 = ((ctrl)||(stateno=19))
trigger1 = p2bodydist X >= 80
trigger1 = (Random<=(var(59)=2)*400+(var(59)>2)*800)||fvar(39)>0
trigger2 = (((p2bodydist X>=40)&&(stateno=210+(statetype=C)*200)&&(time=[11,12]))||((p2bodydist X>=30)&&(stateno=400)&&(time=[9,10]))||(stateno=225))&&(moveguarded)&&(var(59)>4)
trigger2 = (random<=var(59)*46-(var(59)*var(53)*46.01))||fvar(39)>0
trigger2 = var(17) = 1
trigger2 = (enemynear(var(44)),backedgebodydist>20)||(p2bodydist X>=50)
trigger3 = var(53) = 0
trigger3 = ((ctrl)||(stateno=19))
trigger3 = p2bodydist X > 70
trigger3 = var(57)=12||var(57)=6||var(57)=17
trigger3 = p2bodydist Y >= -20
trigger3 = (enemynear(var(44)),backedgebodydist>20)||(frontedgebodydist>70)
trigger3 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
value = 1100

[state -3, 立A派生]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = !ishelper
triggerall = enemynear(var(44)),statetype != L
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = stateno = 200
trigger1 = p2bodydist X <= 10
trigger1 = movehit
value = 201

[state -3, 屈A派生]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = enemynear(var(44)),statetype != L
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = var(17) = 1
trigger1 = enemynear(var(44)),statetype=S||enemynear(var(44)),statetype=C
trigger1 = ((stateno = 400)&&(p2bodydist X<=10))
trigger1 = movecontact
trigger1 = movehit||var(59)>4
value = 401

[state -3, 屈C]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = !ishelper
TriggerAll = RoundState = 2
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
triggerall = (StateType != A)
trigger1 = ((ctrl)||(stateno=19)) && enemynear(var(44)),vel X = -2
trigger1 = enemynear(var(44)),movetype = H
trigger1 = enemynear(var(44)),statetype = A
trigger1 = var(57)=0
trigger1 = p2bodydist X <= 70
trigger1 = fvar(39)=0
trigger1 = !enemynear(var(44)),ctrl
trigger1 = (random<=var(59)*320)||(var(59)>3)||(fvar(39)>0)
trigger2 = (var(57)=12)&&(var(46)=1)
trigger2 = ((ctrl)||(stateno=19))
trigger2 = p2bodydist X <= 70
trigger2 = p2bodydist Y >= -20
value = 420

;===========================================================================

[State -1, 挑発]
type = ChangeState
triggerall = (var(59)>0)||(fvar(39)>0)
triggerall = (StateType != A)
triggerall = (enemynear(var(44)),movetype!=A)||(enemynear(var(44)),hitdefattr=SC,AA,AT,AP)||(enemynear(var(44)),hitdefattr=A,AT,AP)||((facing*enemynear(var(44)),facing)<=0)||(p2dist X != [-70,70])
trigger1 = ((Ctrl)||(stateno=19))
trigger1 = p2bodydist X > 200
trigger1 = life-enemynear(var(44)),life>=600
trigger1 = random<=50-var(59)*11
value = 195
