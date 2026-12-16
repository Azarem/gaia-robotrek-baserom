---------------------------------------------

actor_0CD27C [
  actor < #03, #00, #69, #00, #00, {

  code_0CD281:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0003 )
    LDA #$2000
    TRB $06

  loc_0CD28F:
    COP [walk_to_x] ( #0B, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD28F

  loc_0CD29C:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )

  loc_0CD2A5:
    COP [walk_to_y] ( #08, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD2A5

  loc_0CD2B2:
    COP [set_anim_spd] ( #03, #10 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_0CD2DF )
    COP [set_flag] ( #$8005 )

  loc_0CD2C0:
    COP [walk_to_y] ( #04, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD2C0

  loc_0CD2CD:
    COP [walk_to_x] ( #07, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD2CD

  loc_0CD2DA:
    COP [solid_off]
    COP [destroy_self]
    RTL 
} >
]

string_0CD2DF `[DEF][TPL:4]What are you doing?[N]Stop that![N][PAU:1E]Ah, [PAU:1E]I'm just unlucky![END]`