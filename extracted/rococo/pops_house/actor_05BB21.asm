?BANK 05

---------------------------------------------

actor_05BB21 [
  actor < #00, #00, #49, #00, #00, {

  code_05BB26:
    COP [solid_on]
    COP [set_interact] ( &code_05BB3E )

  code_05BB2C:
    COP [wait_facing] ( &code_05BB2C )
    COP [wander_rect] ( #02, #0C, #13, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05BB2C
} >
]

code_05BB3E {
    COP [branch_if_companions] ( #$0002, &code_05BB64 )
    COP [branch_if_flag] ( #$8188, &code_05BB84 )
    COP [branch_if_flag] ( #$8070, &code_05BB74 )
    COP [branch_if_flag] ( #$8013, &code_05BB5F )
    COP [show_dialog] ( &string_05BBA2 )
    COP [set_flag] ( #$8013 )
    RTL 
}

code_05BB5F {
    COP [show_dialog] ( &string_05BC18 )
    RTL 
}

code_05BB64 {
    COP [branch_if_flag] ( #$8188, &code_05BB6F )
    COP [show_dialog] ( &string_05BD6A )
    RTL 
}

code_05BB6F {
    COP [show_dialog] ( &string_05BD92 )
    RTL 
}

code_05BB74 {
    COP [branch_if_flag] ( #$819A, &code_05BB7F )
    COP [show_dialog] ( &string_05BC3C )
    RTL 
}

code_05BB7F {
    COP [show_dialog] ( &string_05BCC0 )
    RTL 
}

code_05BB84 {
    COP [branch_if_companions] ( #$0002, &code_05BB6F )
    COP [show_dialog] ( &string_05BD05 )
    COP [show_dialog] ( &string_05BD33 )
    COP [set_interact] ( &code_05BB97 )
    RTL 
}

code_05BB97 {
    COP [branch_if_companions] ( #$0002, &code_05BB6F )
    COP [show_dialog] ( &string_05BD33 )
    RTL 
}

string_05BBA2 `[DEF]What do you want?[N]What? You're an inventor?[N]You can't fool me! You're[N]that kid's messenger.[FIN]Just tell him this![N]The next time he bothers[N]my daughter...![END]`

string_05BC18 `[DEF]You can't come into[N]my house![N]Get out! Get out![END]`

string_05BC3C `[DEF][DLY:1]Y..you!! Do you know[N]my daughter? She has[N]left a note behind[N]and disappeared![FIN]Read this![N][PAU:14][PAL:3] I'm going with him.[N] Please forgive me.[N][PAL:0]What does this mean![DLY:0][END]`

string_05BCC0 `[DEF]You...[PAU:1E][DLY:1]Hey , you....![N]If you see my daughter,[N]bring her back![PAU:1E] Please!![DLY:0][END]`

string_05BD05 `[DEF]My daughter is going[N]to marry Coker's son...[NXT]`

string_05BD33 `[DEF]I'll be lonely, but he's[N]such a fine man I[N]guess it's a good thing.[END]`

string_05BD6A `[DEF]A mouse can't understand[N]how I feel![N]Go away!![END]`

string_05BD92 `[DEF]Oh?[N]You're celebrating too?[N]Thank you.[END]`