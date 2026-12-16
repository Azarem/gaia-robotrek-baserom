?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06AB39 [
  actor < #00, #00, #49, #00, #00, {

  code_06AB3E:
    COP [encounter_gate] ( #$0000, #$C042, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [set_interact] ( &code_06AB63 )

  code_06AB55:
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_06AB55 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_06AB55
} >
]

code_06AB63 {
    COP [show_dialog] ( &string_06AB78 )
    COP [set_interact] ( &code_06AB6C )
    RTL 
}

code_06AB6C {
    COP [show_dialog] ( &string_06ABC8 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

string_06AB78 `[DEF]This is the bath used by[N][PAL:2]Meta Crab [PAL:0]the Head Hacker.[N]If anyone else goes in[N]I'll get mad.[END]`

string_06ABC8 `[DEF]You won't listen to[N]reason. Kids who[N]don't understand[N]will be punished![END]`