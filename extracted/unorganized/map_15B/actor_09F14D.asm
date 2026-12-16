---------------------------------------------

actor_09F14D [
  actor < #00, #00, #69, #00, #01, {

  code_09F152:
    COP [set_tile_at] ( #00, #$FC00 )
    COP [set_interact] ( &code_09F179 )
    COP [solid_on]
    COP [mark_resume]
    RTL 
} >
]

code_09F160 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$FD00 )
    COP [solid_off]
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_09F179 {
    COP [branch_if_flags] ( #$1120, #$0122, &code_09F192 )
    COP [branch_if_companions] ( #$0002, &code_09F18D )
    COP [set_resume] ( @code_09F160 )
    RTL 
}

code_09F18D {
    COP [show_dialog] ( &string_09F197 )
    RTL 
}

code_09F192 {
    COP [show_dialog] ( &string_09F1B2 )
    RTL 
}

string_09F197 `[DEF] It's too heavy[N] for a mouse to open[END]`

string_09F1B2 `[DEF][PAL:3] Napoleon, Gateau, sorry.[N] I came to see Rask,[N] I can't help worrying[N][SKP:24]Cookie[PAL:0][END]`