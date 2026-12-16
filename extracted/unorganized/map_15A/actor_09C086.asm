---------------------------------------------

actor_09C086 [
  actor < #00, #00, #49, #00, #00, {

  code_09C08B:
    COP [gate_flag] ( #$814D )
    COP [gate_flag] ( #$8120 )
    COP [solid_on]
    COP [set_interact] ( &code_09C149 )
    COP [branch_if_flag] ( #$8108, &code_09C0CC )
    COP [solid_on_at] ( #00, #06 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C39D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C416 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8001 )

  code_09C0C1:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0002, &code_09C0C1 )
} >
]

code_09C0CC {
    COP [wait_facing] ( &code_09C0CC )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8108, &code_09C0CC )
    COP [branch_if_at_xy_facing] ( #07, #0C, #FF, &code_09C0E4 )
    BRA code_09C0CC
}

code_09C0E4 {
    COP [branch_if_pad_clear] ( #$0400, &code_09C0CC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_09C474 )

  loc_09C0F7:
    COP [walk_to_y] ( #04, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09C0F7

  loc_09C104:
    COP [start_screen_effect] ( #01, #01, #02 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C486 )
    COP [show_dialog] ( &string_09C4C2 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C508 )
    COP [show_dialog] ( &string_09C519 )
    COP [show_dialog] ( &string_09C554 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C57C )
    COP [solid_off_at] ( #00, #02 )
    COP [set_flag] ( #$8108 )
    COP [set_interact] ( &code_09C166 )

  code_09C13C:
    COP [mark_resume]
    COP [wait_facing] ( &code_09C13C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09C13C
}

code_09C149 {
    COP [branch_if_companions] ( #$0002, &code_09C182 )
    COP [branch_if_flag] ( #$810E, &code_09C17D )
    COP [branch_if_flag] ( #$810C, &code_09C170 )
    COP [branch_if_flag] ( #$8108, &code_09C16B )
    COP [show_dialog] ( &string_09C187 )
    RTL 
}

code_09C166 {
    COP [show_dialog] ( &string_09C1B4 )
    RTL 
}

code_09C16B {
    COP [show_dialog] ( &string_09C1FD )
    RTL 
}

code_09C170 {
    COP [show_dialog] ( &string_09C24A )
    COP [set_flag] ( #$810E )
    COP [set_flag] ( #$835B )
    RTL 
}

code_09C17D {
    COP [show_dialog] ( &string_09C327 )
    RTL 
}

code_09C182 {
    COP [show_dialog] ( &string_09C5C3 )
    RTL 
}

string_09C187 `[DEF][TPL:12]...I don't understand...[N][PAU:28]Well...[N]Who are you?[END]`

string_09C1B4 `[DEF][TPL:12]The [TPL:1A] is [PAL:2]Napoleon[PAL:0].[FIN]He's valuable to us.[N]His bark is worse[N][PAU:1E]than his bite.[END]`

string_09C1FD `[DEF][TPL:12]Sorry we got you caught[N]up in this.[FIN]But you look reliable[N]from the first.[N][PAU:1E]I wonder why.[END]`

string_09C24A `[DEF][TPL:12]Rask ...[PAU:1E] isn't it?[N][PAU:1E]I heard from Napoleon.[N]Rask is injured?[FIN]I'm worried...[PAU:1E]But I[N]can't leave here...[FIN]What?[PAU:1E] Napoleon and Gateau?[N][PAU:1E]Someone stole something[N]important from Rask.[FIN]He went to the[N][PAL:2]Cave[PAL:0] to look.[N]If anybody gets their[N]hands on it...[END]`

string_09C327 `[DEF][TPL:12]We came from [N]another planet...[N][PAU:1E]Can you believe that?[FIN]Rask, Gateau and I all[N]did the same job.[N]In spite of that...[N][PAU:1E]Why did Rask...[END]`

string_09C39D `[DF2][TPL:D]It was [PAL:2]Rask[PAL:0]?[N][PAU:1E]...[PAU:28] Didn't he tell[N]you anything?[FIN][TPL:12]He seemed distracted.[FIN]As usual...[N][PAU:1E]Still, I told him about[N]this place...[END]`

string_09C416 `[DFT]...[PAU:1E]Rask![PAU:1E] We were just![N]talking about you![FIN]Hey, [PAU:1E]why did you[N][PAU:1E]leave [PAL:2]Choco[PAL:0]?[N]What happened to you?[N][PAU:1E]And [TPL:0].....?[END]`

string_09C474 `[DEF][TPL:12]Wait a second![END]`

string_09C486 `[DEF]Haven't you seen[N]your double?[N][PAU:28]...What?[PAU:1E] In the town?[N][PAU:1E]Really?[END]`

string_09C4C2 `[DF2][TPL:D]Cookie, [PAU:1E]wait.[FIN]Let him show us[N]whether it's true or not.[N]Then check with Napoleon.[END]`

string_09C508 `[DFT][TPL:12]Hey, [PAU:1E]then I...[END]`

string_09C519 `[DF2][TPL:D]You and I can't tell.[N][PAU:1E]But he's very suspicious,[N]we'll have to watch him.[END]`

string_09C554 `[DEF][TPL:12]...............[N][PAU:1E].......... I see.[NXT]`

string_09C57B `[END]`

string_09C57C `[DEF]I want you to return[N]where Rask and the[N]Robot are.[FIN][PAU:1E]I won't abuse your[N]trust... [PAU:1E]Please.[END]`

string_09C5C3 `[DEF]...I was surprised![N]You can change to[N]that shape? Let's see[N]what you really are.[END]`