---------------------------------------------

actor_0C98AA [
  actor < #00, #00, #69, #00, #00, {

  code_0C98AF:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_0C98ED )

  loc_0C98BB:
    COP [branch_if_focus_id] ( #4E, &code_0C98D8 )
    LDA #$2000
    TSB $06
    LDA #$0100
    TRB $06
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0C98BB

  code_0C98D1:
    COP [branch_if_focus_id] ( #4E, &code_0C98D8 )
    BRA loc_0C98BB
} >
]

code_0C98D8 {
    LDA #$2000
    TRB $06
    LDA #$0100
    TSB $06
    COP [wait_facing] ( &code_0C98D1 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0C98D1
}

code_0C98ED {
    COP [branch_if_flags] ( #$21CB, #$00EF, &code_0C9913 )
    COP [branch_if_flags] ( #$21CA, #$00DD, &code_0C9906 )
    COP [show_dialog] ( &string_0C992A )
    COP [set_flag] ( #$81CA )
    RTL 
}

code_0C9906 {
    COP [show_dialog] ( &string_0C99E5 )
    COP [show_dialog] ( &string_0C9A1B )
    COP [set_flag] ( #$81CB )
    RTL 
}

code_0C9913 {
    COP [show_dialog] ( &string_0C99E5 )
    COP [show_dialog] ( &string_0C9A81 )
    COP [branch_if_id_claimed] ( #52, &code_0C9925 )
    COP [show_dialog] ( &string_0C9AC8 )
    RTL 
}

code_0C9925 {
    COP [show_dialog] ( &string_0C9AE7 )
    RTL 
}

string_0C992A `[DEF]You've found me...[N]I'm Robot K. I'm a[N]programmer.[N]It's not important.[FIN]As a reward, I will[N]give you a hint.[FIN][PAL:2]Scrap 9[PAL:0] and [PAL:2]Scrap 10[PAL:0][N]are the strong parts.[N]They make up the core.[FIN]When you find them[N]don't be in a hurry to[N]combine them find[N]the best combination.[END]`

string_0C99E5 `[DEF]You're here again?[N]You have lots of free[N]time. Well, I'll tell[N]you something.[NXT]`

string_0C9A1B `[DEF][PAL:2]Empty Pack[PAL:0] and [PAL:2]the Repair[PAL:0],[N]you can make a [PAL:2]Quick Pack[PAL:0].[FIN][PAL:2]Quick Pack[N][PAL:0]can be made as often [N]as you like.[END]`

string_0C9A81 `[DEF][PAL:2]Blade 3[PAL:0] and [N][PAL:2]****[PAL:0] can be combined.[N]A Legendary Blade[N]is the result.[NXT]`

string_0C9AC8 `[DEF]What, a [PAL:2]*****[PAL:0]?[N]You don't have one.[END]`

string_0C9AE7 `[DEF]You must have it.[N]That one.[END]`