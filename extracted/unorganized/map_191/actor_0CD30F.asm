---------------------------------------------

actor_0CD30F [
  actor < #03, #00, #69, #00, #00, {

  code_0CD314:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0003 )
    LDA #$2000
    TRB $06

  loc_0CD322:
    COP [walk_to_x] ( #0B, #01, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD322

  loc_0CD32F:
    COP [walk_to_y] ( #08, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD32F

  loc_0CD33C:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )

  loc_0CD345:
    COP [walk_to_y] ( #08, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD345

  loc_0CD352:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0005 )
    COP [set_flag] ( #$8006 )

  loc_0CD35F:
    COP [walk_to_y] ( #04, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD35F

  loc_0CD36C:
    COP [walk_to_x] ( #07, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD36C

  loc_0CD379:
    COP [set_flag] ( #$8007 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
} >
]