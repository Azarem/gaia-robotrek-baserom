---------------------------------------------

actor_06EE9C [
  actor < #00, #00, #68, #00, #00, {

  code_06EEA1:
    COP [gate_flag] ( #$8069 )

  loc_06EEA5:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$1411, #$1415, &code_06EEB2 )
    BRA loc_06EEA5
} >
]

code_06EEB2 {
    COP [mask_input] ( #$FF50 )
    COP [camera_scroll] ( #00, #00, #F8, #01 )
    COP [delay_frames] ( #$00C8 )
    COP [set_flag] ( #$8004 )
    COP [show_dialog] ( &string_06EEF2 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_06EF1A )
    COP [set_flag] ( #$0001 )
    COP [show_dialog] ( &string_06EF95 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_06EFBE )
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$8069 )
    COP [camera_return] ( #01 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_06EEF2 `[DF2][TPL:4]Wait![N]What are you doing here?[N]What are you up to?[NXT]`

string_06EF1A `[DF2]Pipe down! When[N]we find what we're[N]looking for, we'll leave.[N]Just calm down.[FIN]It's hard to work with[N]kids like you about!![N]This mansion is[N]very strange...[NXT]`

string_06EF95 `[DF2][TPL:4]...Hmmm..[N]Scared of ghosts?[N]What a wimp.[NXT]`

string_06EFBE `[DF2]...Uhmmm ... ah...[N][PAU:3C]Just be quiet![N]Oh,[PAU:1E] why do I have to[N]guard such a pest![END]`