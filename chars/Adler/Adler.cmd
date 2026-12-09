;-| Button Remapping |-----------------------------------------------------
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1


;-| Super Motions |--------------------------------------------------------

[Command]
name = "QCB_ab"
command = ~D, DB, B, a+b

[Command]
name = "QCF_ab"
command = ~D, DF, F, a+b

[Command]
name = "DDD_ab"
command = ~D, D, a+b

[Command]
name = "DDD_ab"
command = D, D, a+b

[Command]
name = "QCB_ab"
command = ~D, DB, B, b+c

[Command]
name = "QCF_ab"
command = ~D, DF, F, b+c

[Command]
name = "DDD_ab"
command = ~D, D, b+c

[Command]
name = "DDD_ab"
command = D, D, b+c

[Command]
name = "QCB_ab"
command = ~D, DB, B, a+c

[Command]
name = "QCF_ab"
command = ~D, DF, F, a+c

[Command]
name = "DDD_ab"
command = ~D, D, a+c

[Command]
name = "DDD_ab"
command = D, D, a+c

;-| Special Motions |------------------------------------------------------

[Command]
name = "DP_a"
command = ~F, D, DF, a

[Command]
name = "DP_b"
command = ~F, D, DF, b

[Command]
name = "DP_c"
command = ~F, D, DF, c

[Command]
name = "DD_a"
command = ~D, D, a

[Command]
name = "DD_a"
command = D, D, a

[Command]
name = "DD_b"
command = ~D, D, b

[Command]
name = "DD_b"
command = D, D, b

[Command]
name = "DD_c"
command = ~D, D, c

[Command]
name = "DD_c"
command = D, D, c

[Command]
name = "QCB_a"
command = ~D, DB, B, a

[Command]
name = "QCB_b"
command = ~D, DB, B, b

[Command]
name = "QCB_c"
command = ~D, DB, B, c

[Command]
name = "QCF_a"
command = ~D, DF, F, a

[Command]
name = "QCF_b"
command = ~D, DF, F, b

[Command]
name = "QCF_c"
command = ~D, DF, F, c

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10


[Command]
name = "FF"     ;Required (do not remove)
command = /$F,a+b
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = /$B,a+b
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = a
time = 1

[Command]
name = "recovery";Required (do not remove)
command = b
time = 1

[Command]
name = "recovery";Required (do not remove)
command = c
time = 1

[Command]
name = "recovery";Required (do not remove)
command = x
time = 1

[Command]
name = "recovery";Required (do not remove)
command = y
time = 1

[Command]
name = "recovery";Required (do not remove)
command = z
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /a
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /b
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /c
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /x
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /y
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /z
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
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
name = "holda"
command = /a
time = 1

[Command]
name = "holdb"
command = /b
time = 1

[Command]
name = "holdc"
command = /c
time = 1

[Command]
name = "holdx"
command = /x
time = 1

[Command]
name = "holdy"
command = /y
time = 1

[Command]
name = "holdz"
command = /z
time = 1

[Command]
name = "start"
command = s
time = 1

[Command]
name = "a+b"
command = a+b
time = 1

[Command]
name = "b+c"
command = b+c
time = 1

[Command]
name = "a+c"
command = a+c
time = 1

[Command]
name = "y+z"
command = y+z
time = 1


;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

[Command]
name = "highjump"
command = >~D, U
time = 8
 
[Command]
name = "highjump"
command = >~D, UF
time = 8

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = null;ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]

;===========================================================================
;===========================================================================
[State -1, Götterdämmerung]
type = ChangeState
value = 3900
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "DDD_ab"
triggerall = power >= 2000
triggerall = statetype != A
triggerall = roundstate = 2
triggerall = p2life <= enemy,lifemax*.25
triggerall = var(21) = 0
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 830) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzgeist]
type = ChangeState
value = 3000
triggerall = !numhelper(3010)
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCB_ab"
triggerall = power >= 1000
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 830) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzstrahl]
type = ChangeState
value = 3050
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCF_ab"
triggerall = power >= 1000
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 830) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Exceed Accel]
type = ChangeState
value = 4000
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "y+z" || command = "holdy" && command = "holdz"
triggerall = fvar(19) > 0
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl || stateno = 100
trigger2 = (stateno = [400,420]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 830) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzkugel A]
type = ChangeState
triggerall = var(26) = 0
value = ifelse(statetype=A,1020,1000)
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCF_a"
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
trigger10 = (stateno = [600,620]) && movecontact
;---------------------------------------------------------------------------
[State -1, Blitzkugel B]
type = ChangeState
triggerall = var(26) = 0
value = ifelse(statetype=A,1021,1001)
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCF_b"
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 220) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = [600,620]) && movecontact
;---------------------------------------------------------------------------
[State -1, Blitzkugel C]
type = ChangeState
triggerall = var(26) = 0
value = ifelse(statetype=A,1022,1002)
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCF_c"
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
trigger10 = (stateno = [600,620]) && movecontact

;---------------------------------------------------------------------------
[State -1, Flak Tritt A]
type = ChangeState
value = 1200
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCB_a"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Flak Tritt B]
type = ChangeState
value = 1205
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCB_b"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, EX Flak Tritt]
type = ChangeState
value = 1210
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "QCB_c"
triggerall = statetype != A
triggerall = power >= 500
trigger1 = ctrl
trigger2 = (stateno = [400,421]) && movecontact
trigger2 = prevstateno != [150,153]
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 911 || stateno = 913
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzbombe A]
type = ChangeState
value = 1100
triggerall = var(59)<=0
triggerall = !ishelper
triggerall = command = "DD_a"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = stateno = 5120 && time >= 3
trigger7 = (stateno = 230) && movecontact
trigger8 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzbombe B]
type = ChangeState
value = 1101
triggerall = var(59)<=0
triggerall = !ishelper
triggerall = command = "DD_b"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = stateno = 5120 && time >= 3
trigger7 = (stateno = 230) && movecontact
trigger8 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Blitzbombe C]
type = ChangeState
value = 1102
triggerall = var(59)<=0
triggerall = !ishelper
triggerall = command = "DD_c"
triggerall = power >= 500
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,214]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = stateno = 5120 && time >= 3
trigger7 = (stateno = 230) && movecontact
trigger8 = (stateno = 220) && movehit

;---------------------------------------------------------------------------
[State -1, Reflector]
type = ChangeState
value = 900
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 819) && movecontact
trigger6 = (stateno = 230) && movecontact
trigger7 = stateno = 57
trigger8 = stateno = 5120 && time >= 3
trigger9 = (stateno = 220) && movehit
;---------------------------------------------------------------------------
[State -1, Reflector Repeat]
type = ChangeState
value = 905
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype != A
trigger1 = stateno = [910,911]
trigger1 = time <= 25
trigger1 = time > 5
trigger2 = stateno = 911
trigger2 = time > 5

;---------------------------------------------------------------------------
[State -1, Reflector Repeat]
type = ChangeState
value = 900
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype != A
trigger1 = stateno = [912,913]
trigger1 = time <= 25
trigger1 = time > 5
trigger2 = stateno = 912
trigger2 = time > 5

;---------------------------------------------------------------------------
[State -1, Air Reflector]
type = ChangeState
value = 920
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = (stateno = [600,620]) && movecontact
trigger3 = (stateno = 211) && movecontact

;---------------------------------------------------------------------------
[State -1, Air Reflector Repeat]
type = ChangeState
value = 925
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype = A
trigger1 = stateno = [930,931]
trigger1 = time <= 24
trigger1 = time > 5
trigger2 = stateno = 931
trigger2 = time > 5

;---------------------------------------------------------------------------
[State -1, Air Reflector Repeat]
type = ChangeState
value = 920
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b+c"
triggerall = statetype = A
trigger1 = stateno = [926,927]
trigger1 = time <= 24
trigger1 = time > 5
trigger2 = stateno = 932
trigger2 = time > 5

;===========================================================================
;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = !ishelper
triggerall = var(59)<=0
trigger1 = command = "FF"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Run Back
[State -1, Back Dash]
type = ChangeState
value = 105
triggerall = !ishelper
triggerall = var(59)<=0
trigger1 = command = "BB"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Air Dash]
type = ChangeState
value = 102
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "FF"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact

;---------------------------------------------------------------------------
[State -1, Air Dash Back]
type = ChangeState
value = 103
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "BB"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact


;---------------------------------------------------------------------------
[State -1, Ultra Burst]
type = ChangeState
value = 8050
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = Var(50) != 1
triggerall = command = "y+z"
triggerall = alive && Roundstate = 2
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = stateno = 5120 && time >= 3
trigger4 = stateno = 911 || stateno = 913
trigger4 = time >= 5
trigger5 = stateno = 931 || stateno = 933
trigger5 = time >= 5

;---------------------------------------------------------------------------
[State -1, Ultra Guard Cancel]
type = ChangeState
value = 8060
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = Var(50) != 1
triggerall = command = "y+z"
triggerall = alive && Roundstate = 2
trigger1 = stateno = [120,155]

;---------------------------------------------------------------------------
[State -1, Grab]
type = ChangeState
value = 800
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "z"
triggerall = statetype != A
triggerall = ctrl
trigger1 = stateno != 100
trigger2 = stateno = 911 || stateno = 913
trigger2 = time >= 5

[State -1, Running Grab]
type = ChangeState
value = 820
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "z"
triggerall = statetype != A
trigger1 = stateno = 100

[State -1, Air Grab]
type = ChangeState
value = 840
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "z"
triggerall = statetype = A
trigger1 = ctrl

;===========================================================================
;---------------------------------------------------------------------------
[State -1, 4A]
type = changestate
value = 300
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = statetype != A
trigger1 = ctrl

;===========================================================================
;---------------------------------------------------------------------------
[State -1, 5A]
type = changestate
value = 200
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = (Stateno = [400,401]) && Movecontact
trigger3 = (Stateno = 300) && Movecontact
;---------------------------------------------------------------------------
[State -1, 5AA]
type = ChangeState
value = 201
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = stateno = 200
trigger1 = Movecontact

;---------------------------------------------------------------------------
[State -1, 5AAA]
type = ChangeState
value = 202
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = stateno = 201
trigger1 = Movecontact

;---------------------------------------------------------------------------
[State -1, 5AAAA]
type = ChangeState
value = 203
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = stateno = 202
trigger1 = Movecontact

;---------------------------------------------------------------------------
[State -1, 5B]
type = changestate
value = 210
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = 400) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [2000,2001]) && movecontact
trigger5 = (stateno = 202) && movecontact
trigger6 = (Stateno = 300) && Movecontact
;---------------------------------------------------------------------------
[State -1, 5BB]
type = ChangeState
value = 211
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = stateno = 210
trigger1 = Movecontact
;---------------------------------------------------------------------------
[State -1, 5BBB]
type = ChangeState
value = 212
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = stateno = 211
trigger1 = Movecontact
;---------------------------------------------------------------------------
[State -1, 5BBBB]
type = ChangeState
value = 213
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = stateno = 212
trigger1 = Movehit
;---------------------------------------------------------------------------
[State -1, 5C]
type = ChangeState
value = 220
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (Stateno = [200,202]) && Movecontact
trigger3 = (Stateno = [210,212]) && Movecontact
trigger4 = (Stateno = [400,410]) && Movecontact
trigger4 = prevstateno != [150,153]
trigger5 = stateno = 100
trigger6 = stateno = 911 || stateno = 913
trigger6 = time >= 5
trigger7 = (Stateno = 300) && Movecontact
;---------------------------------------------------------------------------
[State -1, 66A]
type = ChangeState
value = 230
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
trigger1 = statetype != A
trigger1 = Stateno = 100

;---------------------------------------------------------------------------
[State -1, 66B]
type = ChangeState
value = 240
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
trigger1 = statetype != A
trigger1 = Stateno = 100

;---------------------------------------------------------------------------
;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "start"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, 2A]
type = ChangeState
value = 400
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, 2B]
type = ChangeState
value = 410
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,401]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,212]) && movecontact
;---------------------------------------------------------------------------
[State -1, 2C]
type = changestate
value = 420
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,410]) && movecontact
trigger3 = (stateno = [200,202]) && movecontact
trigger4 = (stateno = [210,212]) && movecontact
trigger5 = (stateno = [2000,2001]) && movecontact
trigger6 = stateno = 100
;---------------------------------------------------------------------------
[State -1, jA]
type = changestate
value = 600
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, jAA]
type = changestate
value = 601
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "a"
triggerall = statetype = A
trigger1 = stateno = 600
trigger1 = movecontact

;---------------------------------------------------------------------------
[State -1, jB]
type = changestate
value = 610
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "b"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,601]
trigger2 = movecontact

;---------------------------------------------------------------------------
[State -1, jC]
type = changestate
value = 620
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "c"
triggerall = pos y <= -35
triggerall = statetype = A
triggerall = prevstateno != 620
trigger1 = ctrl
trigger2 = (stateno = [600,610]) && movecontact

;---------------------------------------------------------------------------
[State -1, Jump Cancel]
type = ChangeState
value = 40
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "holdup"
trigger1 = Stateno = 100
trigger2 = (Stateno = [200,201]) && Movecontact
trigger3 = (stateno = [210,210]) && movecontact
trigger4 = (stateno = [410,410]) && movecontact

;---------------------------------------------------------------------------
[State -1, Super Jump]
type = ChangeState
value = 75
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "highjump"
triggerall = fvar(38) < 8
trigger1 = Stateno = 100
trigger2 = (Stateno = [200,202]) && Movecontact
trigger3 = (Stateno = [210,211]) && Movecontact
;---------------------------------------------------------------------------
[State -1, Air Jump]
type = changestate
value = 45
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "holdup"
triggerall = statetype = A
triggerall = var(11) = 1 
triggerall = var(15) < 6
trigger1 = ctrl && vel y > 0
trigger2 = (stateno = [600,610]) && movecontact
;--------------------------------------------------------------------------
[State -1, Air Dash]
type = ChangeState
value = 102
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "FF"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact

;---------------------------------------------------------------------------
[State -1, Air Dash Back]
type = ChangeState
value = 103
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "BB"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact

;---------------------------------------------------------------------------
[State -1, backdash alternate command]
type = ChangeState
value = 105
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "y"
triggerall = command = "holdback"
triggerall = command != "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 5120 && time >= 3
trigger3 = stateno = 911 || stateno = 913

;---------------------------------------------------------------------------
[State -1, Dodge]
type = ChangeState
value = 160
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "y"
triggerall = command != "holdback"
triggerall = command != "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 911 || stateno = 913

;---------------------------------------------------------------------------
[State -1, Forward Dodge]
type = ChangeState
value = 161
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "y"
triggerall = command != "holdback"
triggerall = command = "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = stateno = 5120 && time >= 3
;---------------------------------------------------------------------------
[State -1, Air Dodge]
type = ChangeState
value = 162
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = command = "y"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 931 || stateno = 933

;---------------------------------------------------------------------------
[State -1, Roman Cancel]
type = ChangeState
value = 6060
triggerall = !ishelper
triggerall = var(59)<=0
triggerall =  movetype != H
triggerall = statetype != A
triggerall = command = "x" && power >= 1000
triggerall = !ctrl
triggerall = stateno != [8000,8050]
triggerall = stateno != [4000,4999]
triggerall = stateno != [3000,3999]
triggerall = stateno != 204
triggerall = stateno != [4000,4999]
triggerall = time > 0
trigger1 = movecontact
trigger2 = stateno = 621
trigger2 = var(7) = 1
trigger3 = numhelper > 0
trigger3 = helper,movecontact
trigger4 = numhelper(7777) > 0
;---------------------------------------------------------------------------
[State -1, Air Roman Cancel]
type = ChangeState
value = 6061
triggerall = !ishelper
triggerall = var(59)<=0
triggerall =  movetype != H
triggerall = statetype = A
triggerall = command = "x" && power >= 1000
triggerall = !ctrl
triggerall = stateno != [8000,8050]
triggerall = stateno != [3000,3999]
triggerall = stateno != [3050,3051]
triggerall = stateno != 3002
triggerall = time > 0
trigger1 = movecontact
trigger2 = numhelper > 0
trigger2 = helper,movecontact
trigger3 = numhelper(7777) > 0
trigger3 = stateno != 850
trigger4 = stateno = 850 && animelemtime(7)>=1
trigger5 = stateno = 3002 && animelemtime(4)>2

;---------------------------------------------------------------------------
[State -1, Force Roman Cancel]
type = ChangeState
value = 6060
triggerall = !ishelper
triggerall = var(59)<=0
triggerall =  movetype != H
triggerall = statetype != A
triggerall = stateno != [4000,4999]
triggerall = stateno != 204
triggerall = stateno != [3050,3051]
triggerall = stateno != [3000,3001]
triggerall = numhelper(7777) > 0 
triggerall = numhelper(7777)
triggerall = command = "x" && power >= ifelse(var(28)=2,0,500)
trigger1 = stateno = 3000|| stateno = 3050
trigger1 = !ctrl
;---------------------------------------------------------------------------
[State -1, Force Roman Cancel]
type = ChangeState
value = 6060
triggerall = !ishelper
triggerall = var(59)<=0
triggerall =  movetype != H
triggerall = stateno != [4000,4999]
triggerall = stateno != [3050,3051]
triggerall = stateno != [3000,3001]
triggerall = statetype != A
triggerall = command = "x" && power >= ifelse(var(28)=2,0,500)
triggerall = movecontact
trigger1 = stateno = 3000
trigger1 = movecontact
trigger2 = stateno = 3050
trigger2 = movecontact
trigger3 = stateno = 3052
trigger3 = movecontact
;---------------------------------------------------------------------------
[State -1, Air Force Roman Cancel]
type = ChangeState
value = 6061
triggerall = !ishelper
triggerall = var(59)<=0
triggerall =  movetype != H
triggerall = statetype = A
triggerall = stateno != [3050,3051]
triggerall = command = "x" && power >= ifelse(var(28)=2,0,500)
triggerall = !ctrl
triggerall = stateno != 3002
triggerall = movecontact
triggerall = stateno != 3001
triggerall= stateno = [3000,3080]
trigger1 = !ctrl
trigger2 = numhelper(7777) > 0
trigger3 = stateno = 3002 && animelemtime(4)>2
;---------------------------------------------------------------------------
[State -1, Guard Cancel]
type = ChangeState
value = 204
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = statetype != A
trigger1 = command = "x" || command = "b+c"
trigger1 = command = "holdfwd"
trigger1 = power >= 1000
trigger1 = StateNo = 150 || StateNo = 152 || StateNo = 151 || StateNo = 153

;---------------------------------------------------------------------------
[State -1, Guard Reject]
type = ChangeState
value = 270
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = enemy,hitdefattr != SCA,HA,HP,AT
triggerall = statetype != A
trigger1 = command = "a+b" 
trigger1 = power >= 1000
trigger1 = StateNo = [150,153]
;---------------------------------------------------------------------------
[State -1, Guard Reject]
type = ChangeState
value = 271
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = statetype = A
triggerall = enemy,hitdefattr != SCA,HA,HP,AT
trigger1 = command = "a+b" 
trigger1 = power >= 1000
trigger1 = StateNo = [154,155]

;---------------------------------------------------------------------------
[State -1, Burst]
type = ChangeState
value = 8000
triggerall = !ishelper
triggerall = var(59)<=0
triggerall = stateno != [120,155]
triggerall = numhelper(9000)
triggerall = helper(9000),var(3) <= 0
triggerall = Var(50) != 1
triggerall = command = "y+z"
triggerall = alive && Roundstate = 2
triggerall = movetype = H
triggerall = enemy,hitdefattr != SCA,HA,HP,AT
triggerall = enemy,stateno != [120,155]
triggerall = enemy,stateno != [800,899]
triggerall = enemy,stateno != [3000,4999]
trigger1 = !ctrl
trigger2 = numenemy
trigger2 = enemy,movehit && p2stateno != [3000,4999]
trigger3 = enemy,numhelper
trigger3 = movetype = H && p2stateno != [3000,4999]
trigger4 = numenemy
trigger4 = enemy,movehit && p2stateno != [800,899]

;===========================================================================
;AI-------------------------------------------------------------------------
;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;===========================================================================
;Defense
;===========================================================================
;---------------------------------------------------------------------------
[State -1, Reflector]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = ifelse(statetype=A,920,900)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = inguarddist
triggerall = p2dist x = [-65,65]
triggerall = p2bodydist Y = [-75,75]
triggerall = enemynear,vel X >= 0
triggerall = random <= 450
trigger1 = ctrl

[State -1, Forward Dodge]
type = ChangeState
value = 161
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
triggerall = prevstateno != 161
triggerall = facing != enemynear,facing
trigger1 = p2movetype = A
trigger1 = p2bodydist X = [0,83]
trigger2 = p2movetype = A
trigger2 = stateno = 100
trigger3 = (enemynear,numproj)||(enemynear,hitdefattr=SCA,AP)
trigger4 = PlayerIdExist(helper(33333333),var(3))
trigger4 = (PlayerId(helper(33333333),var(3)), p2bodydist x) + 1 * ((PlayerId(helper(33333333),var(3)), vel x) + 1)*.1 > 3 
trigger4 = (PlayerId(helper(33333333),var(3)), p2bodydist x) + 1 * ((PlayerId(helper(33333333),var(3)), vel x) + 1)*.1 < 7

[State -1, Guard]
type = ChangeState
value = 120
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = inguarddist
trigger1 = ctrl

[State -1, Disable Default Guarding]
type = assertspecial
triggerall = stateno != [120,160]
trigger1 = var(59)>=1 && numenemy
flag = noairguard
flag2 = nocrouchguard
flag3 = nostandguard
;===========================================================================
;Wake Up
;===========================================================================
[State -1, .]
type = ChangeState
value = 900
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = stateno = 5120 && time >= 15
trigger1 = p2movetype = A
trigger1 = p2statetype != A
trigger1 = p2bodydist X = [0,75]
trigger1 = enemynear, Vel X >= 0

;===========================================================================
;Movement
;===========================================================================
;---------------------------------------------------------------------------

[State -1, Run]
type = ChangeState
value = 100
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
trigger1 = p2movetype = H
trigger1 = p2bodydist X > 70

;---------------------------------------------------------------------------

[State -1, backdash]
type = ChangeState
value = 105
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
trigger1 = p2movetype = A
trigger1 = enemynear,Vel X >= 4
trigger2 = prevstateno = 1205

;---------------------------------------------------------------------------

[State -1, Air Dodge]
type = ChangeState
value = 162
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = ctrl
triggerall = time > 9
trigger1 = p2movetype = A 
trigger1 = enemynear, vel X >= 0
trigger2 = (enemynear,numproj)||(enemynear,hitdefattr=SCA,AP)
trigger3 = PlayerIdExist(helper(33333333),var(3))
trigger3 = (PlayerId(helper(33333333),var(3)), p2bodydist x) >= 20 

;---------------------------------------------------------------------------
[State -1, Air Dash]
type = ChangeState
value = 102
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = var(11) = 1
triggerall = ctrl
triggerall = pos Y <= -45
trigger1 = p2bodydist X >= 65

;---------------------------------------------------------------------------
[State -1, Air Dash Back]
type = ChangeState
value = 103
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = (stateno = [600,611]) && moveguarded && prevstateno != 220

;---------------------------------------------------------------------------

[State -1, Jump]
type = ChangeState
value = ifelse(random<=700,900,40)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
triggerall = stateno != [40,53]
triggerall = stateno != [160,162]
trigger1 = PlayerIDExist(helper(33333333),var(3))
trigger1 = ceil(PlayerID(helper(33333333),var(3)), p2bodydist x + 1 * (PlayerID(helper(33333333),var(3)), vel x) + 1 = ceil( 95 / abs(const(velocity.jump.y)))*.1)
trigger2 = enemynear,movetype = A
trigger2 = enemynear,statetype != A
trigger3 = (enemynear,numproj)||(enemynear,hitdefattr=SCA,AP)
trigger3 = enemynear,movetype = A
trigger3 = p2bodydist X = [35,500]
trigger3 = enemynear, Vel X != 0
trigger4 = (Stateno = 300) && Movecontact
trigger4 = prevstateno != [150,153]
trigger5 = enemynear,movetype = A
trigger5 = p2bodydist X = [0,35]
trigger5 = enemynear,statetype != A

;---------------------------------------------------------------------------
[State -1, Jump Forward]
type = varset
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = stateno = 40 || stateno = 45
trigger1 = p2movetype = H
sysvar(1) = 1

;===========================================================================
;Ground to Air
;===========================================================================
;---------------------------------------------------------------------------
[State -1, Jump Forward]
type = varset
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = stateno = 40 || stateno = 45
trigger1 = p2movetype = H
sysvar(1) = 1

;---------------------------------------------------------------------------
[State 0, Taunt]
type = ChangeState
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 3
triggerall = var(21) = 0
triggerall = statetype != A
trigger1 = ctrl
triggerall = prevstateno != [190,199]
value = 195

[State -1, 5A]
type = ChangeState
value = 3000
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,10,5)
trigger1 = ctrl
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = numhelper(3080)=0
triggerall = numhelper(3010)=0
triggerall = power >= 1000
triggerall = statetype!=A

[State 0, Taunt]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = fvar(19)>0
trigger1 = stateno = 210
trigger1 = movehit
value = 4000

[State -1, Grab]
type = ChangeState
value = 800
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2statetype != A
triggerall = p2statetype != L
triggerall = p2movetype != H
triggerall = p2bodydist X = [0,20]
triggerall = enemynear,ctrl = 0
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = ifelse(random<=450,300,ifelse(p2bodydist x<10,400,200))
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2bodydist X = [-10,40]
triggerall = p2bodydist y = [0,15]
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = ifelse(p2bodydist x < 40 && enemy,pos y > -20,210,200)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2bodydist X = [0,60]
triggerall = enemy,pos Y = [-70,0]
trigger1 = ctrl

[State -1, Ultra Burst]
type = ChangeState
value = 8050
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = var(50) = 0
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = life < lifemax/3
triggerall = random <= 300
trigger1 = ctrl 

[State -1, Burst]
type = changestate
value = 8000
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = Var(50) = 0
triggerall = StateType != L
triggerall = alive && Roundstate = 2
triggerall = movetype = H
triggerall = life < Lifemax/3
triggerall = p2dist X = [-45,45]
triggerall = p2dist Y = [-60,15]
triggerall = enemy,hitdefattr != SCA,HA,HP,AT
triggerall = enemy,stateno != [120,155]
triggerall = enemy,stateno != [800,899]
triggerall = enemy,stateno != [3000,4999]
trigger1 = !ctrl
trigger2 = numenemy
trigger2 = enemy,movehit && p2stateno != [3000,4999]
trigger3 = enemy,numhelper
trigger3 = movetype = H && p2stateno != [3000,4999]
trigger4 = numenemy
trigger4 = enemy,movehit && p2stateno != [800,899]

[State -1, .]
type = changestate
value = 100
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,40,25)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = statetype != A
triggerall = p2bodydist X > 120
trigger1 = ctrl

[State -1, .]
type = changestate
value = 1000+random%3
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,20,10)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = statetype != A
triggerall = !var(26)
triggerall = p2bodydist X < 120
trigger1 = ctrl

[State -1, .]
type = changestate
value = ifelse(numhelper(9880),1200,1000)
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,20,10)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = statetype != A
triggerall = p2bodydist X >= 120
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
value = 200
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movehit
trigger1 = stateno = 300
trigger2 = stateno = 400
trigger2 = movecontact
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 420
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = moveguarded
trigger1 = stateno = 410
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 220
trigger1 = moveguarded
trigger1 = stateno = 420
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, Grab]
type = ChangeState
value = 800
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2statetype != A
triggerall = p2statetype != L
triggerall = p2movetype != H
triggerall = p2bodydist X = [0,15]
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
value = 201
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movecontact
trigger1 = stateno = 200
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 202
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movecontact
trigger1 = stateno = 201
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 210
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movecontact
trigger1 = stateno = 202
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, jAA]
type = ChangeState
value = 610
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = var(36) = 1
trigger1= stateno = 600 && movehit

[State -1, jAA]
type = ChangeState
value = 620
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
trigger1 = stateno = 610
trigger1 = movehit

[State -1, jAA]
type = ChangeState
value = 1021
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
trigger1 = stateno = 620
trigger1 = movehit

[State -1, jA]
type = changestate
value = 600
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = p2bodydist X = [-5,80]
trigger1 = ctrl

;---------------------------------------------------------------------------

[State -1, jB]
type = ChangeState
value = 610
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = var(36) = 1
triggerall = p2statetype = A
triggerall = p2bodydist X = [0,60]
triggerall = p2bodydist Y = [-50,40]
trigger1 = ctrl

;===========================================================================
;Air to Ground
;===========================================================================

[State -1, jB]
type = ChangeState
value = 610
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = p2statetype != A
triggerall = vel Y > 0
triggerall = p2bodydist X = [-50,50]
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
value = 211
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movehit
trigger1 = stateno = 210
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 410
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = moveguarded
trigger1 = stateno = 210
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 400
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = moveguarded
trigger1 = stateno = 410
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 220
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = moveguarded
trigger1 = stateno = 400
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = 420
trigger1 = moveguarded
triggerall = random <= 500
trigger1 = stateno = 211
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = 212
trigger1 = movecontact
trigger1 = stateno = 211
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
value = ifelse(enemy,life <enemy,lifemax*.25 && power = powermax && var(21)=0,3900,3050)
trigger1 = anim = 860 && animelemtime(1)>=3
trigger1 = stateno = 214
triggerall = !ishelper
triggerall = power >= 1000
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 213
trigger1 = movecontact
trigger1 = stateno = 212
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 1200
trigger1 = anim = 860 && animelemtime(1)>=3
trigger1 = stateno = 214
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, 5A]
type = ChangeState
value = 1101
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
trigger1 = movecontact
trigger1 = stateno = 420
trigger2 = movehit
trigger2 = stateno = 410
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2

[State -1, Wake up]
type = ChangeState
value = 900
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = !ishelper
triggerall = var(59)>=1 && numenemy
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = stateno = 5120 && time >= 1
trigger1 = enemynear,movetype = A
trigger1 = p2statetype != A
trigger1 = p2bodydist X = [10,50]
trigger1 = p2bodydist Y = [-165,0]

[State -1, .]
type = ChangeState
value = 3900
triggerall = random <= (var(59)>=1)*ifelse(var(59)>=1>=6,120,30)
triggerall = var(59)>=1 && numenemy
triggerall = power >= 2000
triggerall = statetype != A
triggerall = roundstate = 2
triggerall = p2life <= lifemax*.25
triggerall = var(21) = 0
trigger1 = stateno = 212 && movehit
trigger2 = stateno = 420 && movehit
trigger4 = helper(1050),movehit && ctrl
trigger4 = numhelper(1050)