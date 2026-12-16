?BANK 0C

?INCLUDE 'actor_0CE6D7'

---------------------------------------------

actor_0CE80A [
  actor < #00, #00, #49, #00, #00, {

  code_0CE80F:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #20, #01, &code_0CE818 )
    RTL 
} >
]

code_0CE818 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &actor_0CE6D7.string_0CE712 )
    COP [show_dialog] ( &actor_0CE6D7.string_0CE73C )
    COP [set_flag] ( #$8003 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0005 )
    JMP $&actor_0CE6D7.code_0CE6F5
}