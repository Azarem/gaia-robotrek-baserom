?INCLUDE 'chunk_018000'

---------------------------------------------

actor_089BE8 [
  actor < #0E, #00, #49, #00, #01, {

  code_089BED:
    COP [gate_flag] ( #$80E3 )
    COP [branch_if_flag] ( #$80E2, &code_089C09 )
    LDA #$0100
    TRB $06

  code_089BFC:
    COP [set_interact] ( &code_089CA2 )
    COP [solid_on]

  loc_089C02:
    COP [set_anim] ( #0E )
    COP [wait_anim_done]
    BRA loc_089C02
} >
]

code_089C09 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8001 )
    COP [solid_off]
    COP [set_anim_spd_vx] ( #0D, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0D, #03, #01 )
    COP [wait_anim_frames]
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on_at] ( #00, #02 )

  code_089C3B:
    COP [show_dialog] ( &string_089CA8 )
    COP [branch_if_slots_below] ( #01, &code_089C97 )
    COP [show_dialog] ( &string_089D5C )
    COP [claim_id] ( #5E, &code_089C97 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_089C65
    RTL 

  loc_089C65:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_089D80 )
    COP [solid_off]
    COP [solid_off_at] ( #01, #01 )
    COP [solid_off_at] ( #00, #02 )
    COP [set_anim_spd_vx] ( #0D, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0D, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0D, #0A, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$80E3 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_089C97 {
    COP [show_dialog] ( &string_089D34 )
    COP [unmask_input] ( #$FF50 )
    JMP $&code_089BFC
}

code_089CA2 {
    COP [set_resume] ( @code_089C3B )
    RTL 
}

string_089CA8 `[DEF]I'm sorry, master.[N]I worry about you[N]so much. And I've[N]been a burden to you.[FIN]I thought I'd give[N]this to you... I used[N]to use it when I was the[N]leader of the Hackers.[NXT]`

string_089D34 `[DEF]...But your[N]inventory is full.[N]You'll have to[N]have to rearrange it.[END]`

string_089D5C `[DEF] [NAM:0] received [N][PAL:2] Leader's Badge[PAL:0]!`

string_089D80 `[DEF]Now the [PAL:2]Leaders' Room[PAL:0][N]is accessible.[N]You can get in with this.[FIN]I'd go with you if I[N]could, but I would be[N]a burden again.[N][PAU:1E]Master! Press on![END]`