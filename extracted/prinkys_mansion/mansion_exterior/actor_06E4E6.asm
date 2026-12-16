---------------------------------------------

actor_06E4E6 [
  actor < #00, #00, #49, #00, #00, {

  code_06E4EB:
    COP [gate_flag_expr] ( #$1456, #$806F )
    COP [solid_on]
    COP [set_interact] ( &code_06E509 )

  code_06E4F7:
    COP [wait_facing] ( &code_06E4F7 )
    COP [wander_rect] ( #02, #17, #0A, #1E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_06E4F7
} >
]

code_06E509 {
    COP [branch_if_focus_id] ( #56, &code_06E513 )
    COP [show_dialog] ( &string_06E532 )
    RTL 
}

code_06E513 {
    COP [branch_if_flag] ( #$806F, &code_06E52D )
    COP [branch_if_flag] ( #$806E, &code_06E528 )
    COP [show_dialog] ( &string_06E53F )
    COP [set_flag] ( #$806E )
    RTL 
}

code_06E528 {
    COP [show_dialog] ( &string_06E5BE )
    RTL 
}

code_06E52D {
    COP [show_dialog] ( &string_06E5C2 )
    RTL 
}

string_06E532 `[DEF]Woof! Woof![END]`

string_06E53F `[DEF]What???[N]You can understand[N]what I'm saying? Woof?[FIN]What? Key?[N]... Since you saved my[N]master, I'll tell you[N]something special. Woof![FIN][::]Take a good look[N]around this well. Woof!![END]`

string_06E5BE `[DEF][JMP:&string_06E53F+M]`

string_06E5C2 `[DEF]The one with the key[N]fell into the well.[N]I'll make trouble[N]for him! Woof!![FIN]The [PAL:2]Clock Tower[PAL:0] was[N]what he was looking for.[N]The Key was to the[N]Clock Tower. Woof![END]`