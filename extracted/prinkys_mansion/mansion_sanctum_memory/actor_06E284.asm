---------------------------------------------

actor_06E284 [
  actor < #00, #00, #49, #00, #00, {

  code_06E289:
    COP [gate_flag] ( #$805E )
    COP [companion_sprite_reset]
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06E2C8 )
    COP [set_flag] ( #$8001 )
    COP [delay_frames] ( #$00B4 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06E386 )
    COP [delay_frames] ( #$0064 )
    COP [set_flag] ( #$805E )
    COP [request_map] ( #$0049, #06, #00, #17, #03 )
    COP [mark_resume]
    RTL 
} >
]

string_06E2C8 `[DEF]... So, you want me[N]to hide this stone[N]somewhere in the mansion?[N]Rask?[FIN][PAL:2]Sorry to trouble you,[N]Count. I think it will[N]be safe here...[FIN][PAL:0]Nothing to worry about.[N]I'm indebted to you.[N]I just thought of a [N]great hiding place.[END]`

string_06E386 `[DEF][PAL:2][DLY:7]......[DLY:0]Hey...[N][PAU:2C]...you...?[PAL:0][END]`