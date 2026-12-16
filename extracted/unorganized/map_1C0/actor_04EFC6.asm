?INCLUDE 'chunk_048000'

---------------------------------------------

actor_04EFC6 [
  actor < #00, #00, #4C, #00, #00, {

  code_04EFCB:
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #27, #02 )
    COP [wait_anim_frames]

  loc_04EFDC:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    LDA $09C0
    BEQ loc_04EFDC
    COP [set_anim] ( #1A )
    COP [wait_anim_done]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$0004
    BEQ loc_04F003
    RTL 

  loc_04F003:
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [mark_resume]
    LDA $09C0
    CMP #$0006
    BEQ loc_04F015
    RTL 

  loc_04F015:
    COP [teleport_xy_facing] ( #08, #09, #00 )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]

  loc_04F01F:
    COP [set_anim_spd] ( #01, #08 )
    COP [wait_anim_frames]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$0008
    BNE loc_04F01F
    COP [repeat_begin] ( #$0003 )
    COP [teleport_xy_facing] ( #0A, #0A, #00 )
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [teleport_xy_facing] ( #0C, #09, #00 )
    COP [set_anim_spd] ( #28, #04 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    INC $09C0
    COP [teleport_xy_facing] ( #08, #09, #00 )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$000C
    BEQ loc_04F076
    RTL 

  loc_04F076:
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]

code_04F084 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$0002
    BNE code_04F084
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$0005
    BEQ loc_04F0A4
    RTL 

  loc_04F0A4:
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C2
    CMP #$0001
    BCS loc_04F0B4
    RTL 

  loc_04F0B4:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C2
    CMP #$0002
    BCS loc_04F0C4
    RTL 

  loc_04F0C4:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C2
    CMP #$0003
    BCS loc_04F0D4
    RTL 

  loc_04F0D4:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$000A
    BCS loc_04F0E4
    RTL 

  loc_04F0E4:
    COP [set_anim_spd] ( #03, #0C )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [mark_resume]
    RTL 
}