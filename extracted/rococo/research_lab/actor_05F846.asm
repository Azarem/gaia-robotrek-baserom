?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05F846 [
  actor < #00, #00, #49, #00, #00, {

  code_05F84B:
    COP [gate_flag] ( #$801D )
    LDA $060E
    BIT #$0700
    BNE loc_05F886
    COP [branch_if_flag] ( #$801C, &code_05F875 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_05F910 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$801C )
} >
]

code_05F875 {
    COP [solid_on]
    COP [set_interact] ( &code_05F906 )

  code_05F87B:
    COP [wait_facing] ( &code_05F87B )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05F87B

  loc_05F886:
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [start_screen_effect] ( #02, #02, #01 )
    COP [delay_frames] ( #$001E )
    COP [claim_id] ( #49, &code_05F90B )
    COP [show_dialog] ( &string_05FA31 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05F8BD
    RTL 

  loc_05F8BD:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_05FB53 )
    COP [queue_sfx_3] ( #28 )
    COP [delay_frames] ( #$003E )
    COP [show_dialog] ( &string_05FB6E )
    COP [set_flag] ( #$83C0 )
    COP [set_flag] ( #$801D )

  loc_05F8D8:
    COP [walk_to_y] ( #04, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05F8D8

  loc_05F8E5:
    COP [walk_to_x] ( #07, #11, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05F8E5

  loc_05F8F2:
    COP [walk_to_y] ( #04, #11, #0E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05F8F2

  loc_05F8FF:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_05F906 {
    COP [show_dialog] ( &string_05F910 )
    RTL 
}

code_05F90B {
    COP [show_dialog] ( &string_05FA01 )
    RTL 
}

string_05F910 `[DEF][TPL:1]This is an [N][PAL:2]Invention Machine[PAL:0].[FIN]Inventors use it to[N]invent things.[FIN]Reading and the like[N][PAL:2]speaking with people[N]will give you ideas.[FIN][PAL:2]Combining items will[N][PAL:0]also work.[FIN]So[N][PAL:2]your [TPL:1D]can be made,[N]maintenaned,[N]and powered up.[PAL:0] [N]are also possible.[FIN][JMP:&string_05F9E3+M]`

string_05F9E3 `[DEF][::][PAL:2][TPL:1][PAL:0]First [NAM:0], Create a[N]Robot.[N][END]`

string_05FA01 `[DEF][TPL:1] Then you might become[N] an "Inventor in training.ˮ[END]`

string_05FA31 `[DEF][TPL:1]Cool! A [TPL:1C].[N]Now do the maintenance[N]and Power Ups.[FIN]With the Invention[N]Machine, A [PAL:2][TPL:1C]'s strength[N]can be programmed.[N][PAL:0]Test it later.[FIN]Now I'll give you a[N]little transceiver.[N]You can communicate[N]with me anywhere.[FIN]Use it when you need me.[N]When you want to use it,[N][PAL:2]equip, it first.[N]Then use the [E2:4000] Button.[FIN][PAL:0] [NAM:0] received the[N][PAL:2] Transceiver[PAL:0]!`

string_05FB53 `[DEF]I will call you when I[N]need you.[N].....[NXT]`

string_05FB6E `[DEF]You'll know by this[N]sound. Remember it.[FIN]Well, one task is done.[N]Well, let's go upstairs.[FIN]Oh, yeah,[N][PAL:2]about your [TPL:1C].[N]Show it to your father.[N][PAL:0]It will make him happy.[END]`