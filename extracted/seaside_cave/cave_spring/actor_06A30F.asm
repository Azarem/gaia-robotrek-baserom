---------------------------------------------

actor_06A30F [
  actor < #00, #00, #69, #00, #01, {

  code_06A314:
    COP [set_interact] ( &code_06A31B )

  loc_06A318:
    COP [mark_resume]
    RTL 
} >
]

code_06A31B {
    COP [queue_player_script] ( #09, &code_06A321 )
    RTL 
}

code_06A321 {
    COP [show_dialog] ( &string_06A327 )
    BRA loc_06A318
}

string_06A327 `[DEF] This spring is[N] very alkali.[N] Good for what ails you.[END]`