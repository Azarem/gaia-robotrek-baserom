?BANK 07

---------------------------------------------

village_relief_07B2DF {
    COP [set_interact] ( &code_07B2F0 )
    COP [solid_on]

  code_07B2E5:
    COP [wait_facing] ( &code_07B2E5 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_07B2E5
}

code_07B2F0 {
    COP [show_dialog] ( &string_07B2F5 )
    RTL 
}

string_07B2F5 `[DEF]It's raining![N]It's raining![N]You did it![END]`