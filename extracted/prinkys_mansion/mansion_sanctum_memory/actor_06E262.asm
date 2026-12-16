---------------------------------------------

actor_06E262 [
  actor < #00, #00, #49, #00, #00, {

  code_06E267:
    COP [gate_flag] ( #$805E )

  loc_06E26B:
    COP [branch_if_flag] ( #$8001, &code_06E278 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_06E26B
} >
]

code_06E278 {
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0001 )
    BRA loc_06E26B
}