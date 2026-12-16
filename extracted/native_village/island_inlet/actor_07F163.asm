---------------------------------------------

actor_07F163 [
  actor < #00, #00, #49, #00, #00, {

  code_07F168:
    COP [gate_flag] ( #$80BE )
    COP [solid_on]
    COP [set_interact] ( &code_07F1C2 )

  code_07F172:
    COP [branch_if_flag] ( #$80BC, &code_07F183 )
    COP [wait_facing] ( &code_07F172 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_07F172
} >
]

code_07F183 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$80BE )

  loc_07F18B:
    COP [walk_to_x] ( #07, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07F18B

  loc_07F198:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07F2B9 )

  loc_07F1A1:
    COP [walk_to_x] ( #06, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07F1A1

  loc_07F1AE:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07F1AE

  loc_07F1BB:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_07F1C2 {
    COP [show_dialog] ( &string_07F1D0 )
    COP [set_interact] ( &code_07F1CB )
    RTL 
}

code_07F1CB {
    COP [show_dialog] ( &string_07F24D )
    RTL 
}

string_07F1D0 `[DEF][TPL:4][DLY:1]What![PAU:28][DLY:0] Dr.Einst has gotten[N]away on a boat![N]I tracked him this far![FIN]He was in such a hurry[N]he dropped something.[N]That capsule over there.[END]`

string_07F24D `[DEF][TPL:4]What? Why won't you[N]open the capsule? You're[N]becoming a chicken.[FIN]He's a mad inventor![N]There's probably some[N]strange device in there.[END]`

string_07F2B9 `[DEF][TPL:4][DLY:1]Wait, [PAU:1E]something[N]happened in Rococo!?[FIN][DLY:0]Hmmm... [PAU:1E]I smell a rat.[N]I'm worried about Dr.Einst,[N]but first things first.[N][DLY:1]I've gotta go![DLY:0][END]`