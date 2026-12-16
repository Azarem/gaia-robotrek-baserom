---------------------------------------------

actor_0CBA22 [
  actor < #00, #00, #49, #00, #00, {

  code_0CBA27:
    COP [gate_flag_expr] ( #$1144, #$8143 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CBA5D )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$8001 )
    COP [queue_sfx_2] ( #0C )
    COP [repeat_begin] ( #$003C )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
} >
]

string_0CBA5D `[DEF][TPL:E][NAM:0], [N][PAU:14]this is the end.[N][PAU:14]Good job.[END]`