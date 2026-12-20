?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05B263 [
  actor < #00, #00, #41, #00, #00, {

  code_05B268:
    COP [gate_flag] ( #$8131 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8132 )
    COP [delay_frames] ( #$001E )
    COP [camera_scroll] ( #00, #00, #FB, #01 )
    LDA #$0800
    TSB $06
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_05B36B )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05B39C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05B3D0 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05B473 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05B4AD )
    COP [branch_if_slots_below] ( #01, &code_05B338 )

  code_05B2B8:
    COP [show_dialog] ( &string_05B59B )
    COP [claim_id] ( #54, &code_05B338 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05B2D9
    RTL 

  loc_05B2D9:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_05B5BB )
    COP [solid_off]
    STZ $30

  loc_05B2E5:
    COP [walk_seeks] ( #03, #01, #04, #11 )
    COP [wait_anim_done]
    BRA loc_05B2E5

  loc_05B2EF:
    COP [walk_to_x] ( #07, #11, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B2EF

  loc_05B2FC:
    COP [walk_to_y] ( #04, #11, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B2FC

  loc_05B309:
    COP [set_flag] ( #$8001 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [camera_return] ( #11 )

  loc_05B315:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B315

  loc_05B322:
    COP [walk_to_y] ( #04, #11, #36 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B322

  loc_05B32F:
    COP [solid_off]
    COP [set_flag] ( #$8131 )
    COP [destroy_self]
    RTL 
} >
]

code_05B338 {
    COP [show_dialog] ( &string_05B603 )
    COP [solid_on_at] ( #01, #04 )
    COP [solid_on_at] ( #02, #03 )
    COP [unmask_input] ( #$FF50 )

  code_05B348:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_slots_below] ( #01, &code_05B348 )
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [solid_off_at] ( #01, #04 )
    COP [solid_off_at] ( #02, #03 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    JMP $&code_05B2B8
}

string_05B36B `[DEF][TPL:15]This will be a shock,[N]but we're from the planet[N][PAL:2]Choco[PAL:0].[NXT]`

string_05B39C `[DEF]This is Princess [PAL:3]Tira[PAL:0].[N][NAM:0], we came to[N]ask you to help us.[NXT]`

string_05B3D0 `[DEF]On Choco,[N]the,[PAL:2] Hackers[PAL:0] have[N]launched an attack.[FIN][PAU:1E]The surface was burned,[N]and we ran[N]to the shelter.[FIN][TPL:E]One of my [PAU:1E]ancestors,[N][PAL:3]Cookie[PAL:0][PAU:1E], told me to[N][PAU:1E]come here to[PAU:1E] see you.[NXT]`

string_05B473 `[DEF][TPL:15][DLY:1]Princess![PAU:28] I'll tell him!![N][PAU:28][DLY:0]Your explanation[N]would take so long.[NXT]`

string_05B4AD `[DEF]A [TPL:0] is[N]now in your possession.[N]“Use its power”, [PAL:3]Cookie[PAL:0]'s[N]will said.[FIN]The Hackers have a[N][PAL:2]Fortress[PAL:0] with a[N]strong power. We need the[N][TPL:0] to destroy it.[FIN][TPL:2]Uhn...[N][PAU:1E]It's hard to believe...[FIN][TPL:15]But it's true.[N]In exchange, I[N]will give you this.[FIN]If you help me, you[N]can use this.[N]This will take you to[N]Choco.[NXT]`

string_05B59B `[DEF] [NAM:0] has gotten[N] the [PAL:2]Spaceship[PAL:0]!`

string_05B5BB `[DEF]Now we must go.[N]We'll be awaiting good[N]news from you.[N][PAU:3C]Princess, [PAU:1E]shall we go?[END]`

string_05B603 `[DEF]Wait... Your inventory[N]seems to be full...[N]Please rearrange[N]your possessions.[END]`