?BANK 08

?INCLUDE 'actor_08A981'

---------------------------------------------

actor_08C3AA [
  actor < #00, #00, #49, #00, #00, {

  code_08C3AF:
    COP [solid_on]
    COP [set_interact] ( &code_08C3E6 )

  code_08C3B5:
    COP [branch_if_flag] ( #$8004, &code_08C3CD )
    COP [wait_facing] ( &code_08C3B5 )
    COP [wander_rect] ( #20, #2C, #10, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_08C3B5
} >
]

code_08C3CD {
    LDA #$0100
    TRB $06
    COP [branch_if_flag] ( #$8005, &code_08C3DF )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08C3CD
}

code_08C3DF {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08C3DF
}

code_08C3E6 {
    COP [branch_if_companions] ( #$0002, &actor_08A981.code_08AA68 )
    COP [switch_param] ( #04, #04, &code_08C3FB )
    COP [show_dialog] ( &string_08C429 )
    COP [set_flag] ( #$8003 )
    RTL 
}

code_08C3FB {
    COP [show_dialog] ( &string_08C400 )
    RTL 
}

string_08C400 `[DEF]I lost the draw[N]so I have to go...[N][PAU:1E]Too bad...[END]`

string_08C429 `[DEF]Is Tira safe?[N]I hope nothing[N]happens to her.[END]`