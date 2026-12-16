---------------------------------------------

actor_0797D7 [
  actor < #00, #00, #69, #00, #01, {

  code_0797DC:
    COP [set_interact] ( &code_0797E3 )

  loc_0797E0:
    COP [yield]
    RTL 
} >
]

code_0797E3 {
    COP [queue_player_script] ( #06, &code_0797E9 )
    RTL 
}

code_0797E9 {
    COP [show_dialog] ( &string_0797EF )
    BRA loc_0797E0
}

string_0797EF `[DEF] [NAM:0] found a[N][PAL:2] Diary[PAL:0] on the bed![N][PAU:1E] The Diary looks old.[FIN][PAL:2] * Month, * Day[N] The Android, Nagisa,[N] is finished. No one can[N] tell she's an Android.[FIN] Nagisa looks like my[N] late wife when she[N] was young.[FIN] As if she's come back.[N] I'm a little embarrassed.[FIN] Little [NAM:0],[N] if he thinks[N] of her as his mother,[N] it will be a success.[FIN][PAL:0] [NAM:0] put the Diary[N] back where he found it.[END]`