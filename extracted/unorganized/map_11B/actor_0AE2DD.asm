---------------------------------------------

actor_0AE2DD [
  actor < #00, #00, #68, #00, #00, {

  code_0AE2E2:
    COP [gate_flag] ( #$80EB )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$003C )
    COP [camera_scroll] ( #00, #00, #F0, #03 )
    COP [delay_frames] ( #$00A0 )
    COP [show_dialog] ( &string_0AE322 )
    COP [set_flag] ( #$8005 )
    COP [show_dialog] ( &string_0AE391 )
    COP [set_flag] ( #$8006 )
    COP [show_dialog] ( &string_0AE3CD )
    COP [set_flag] ( #$0005 )
    COP [set_flag] ( #$80EB )
    COP [camera_return] ( #03 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

string_0AE322 `[DF2][TPL:A]...I don't get it![N]Why do the Hackers[N]care about this stone?[FIN]Akihabara thinks it's[N]connected to time...[N]No matter how I check it,[N]it's just a stone...[NXT]`

string_0AE391 `[DF2][TPL:B]Giving up already?[N]Should Dr.Akihabara[N]analyze it again?[NXT]`

string_0AE3CD `[DF2][TPL:A]Hmmm...[N][PAU:1E]No, [PAU:1E]that's[N]against my principles![END]`