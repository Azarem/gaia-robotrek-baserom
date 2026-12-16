---------------------------------------------

actor_07D56F [
  actor < #00, #00, #49, #00, #00, {

  code_07D574:
    COP [gate_flag] ( #$80B0 )
    COP [solid_on]
    COP [set_interact] ( &code_07D589 )

  code_07D57E:
    COP [wait_facing] ( &code_07D57E )
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    BRA code_07D57E
} >
]

code_07D589 {
    COP [show_dialog] ( &string_07D58E )
    RTL 
}

string_07D58E `[DEF]The Shaman has devoted[N]himself to the service of[N]the Deity! It's a[N]very important job![FIN]The Shaman can hear the[N]voice of the Deity! If you[N]interfere you will be[N]punished! Go away![END]`