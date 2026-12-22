?BANK 04

?INCLUDE 'actor_04DF6F'
?INCLUDE 'actor_04E0B4'

---------------------------------------------

actor_04DEB4 [
  actor < #01, #00, #4C, #00, #00, {

  code_04DEB9:
    COP [load_bitmap] ( $7FD000 )
    COP [repeat_begin] ( #$0078 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [delay_frames] ( #$0078 )
    INC $09C0
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0030 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ code_04DEF0
    RTL 
} >
]

code_04DEF0 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0080 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ code_04DF09
    RTL 
}

code_04DF09 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0030 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0004
    BEQ code_04DF22
    RTL 
}

code_04DF22 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0080 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0005
    BEQ loc_04DF3B
    RTL 

  loc_04DF3B:
    COP [set_anim_spd] ( #00, #78 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0006
    BEQ loc_04DF51
    RTL 

  loc_04DF51:
    COP [switch_param] ( #00, #08, &code_04DF5F, &code_04DF5F, &code_04DF5F, &actor_04E0B4.code_04E0E0, &actor_04DF6F.code_04DF9B )
}

code_04DF5F {
    COP [walk_to_y] ( #04, #01, #1F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04DF5F

  loc_04DF6C:
    COP [destroy_self]
    RTL 
}