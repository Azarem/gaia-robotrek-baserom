---------------------------------------------

actor_09BE72 [
  actor < #03, #00, #69, #80, #00, {

  code_09BE77:
    COP [set_interact] ( &code_09BE7E )
    COP [yield]
    RTL 
} >
]

code_09BE7E {
    COP [branch_if_map] ( #$0089, &code_09BE8F )
    COP [branch_if_map] ( #$0083, &code_09BE8F )
    COP [show_dialog] ( &string_09BE94 )
    RTL 
}

code_09BE8F {
    COP [show_dialog] ( &string_09BEE9 )
    RTL 
}

string_09BE94 `[DEF][PAL:2] Super Refreshing Ordered[N] by Comm. Blackmore[N][PAL:3] Hacker's Soda[N][PAL:2] will make you strong![PAL:0][END]`

string_09BEE9 `[DEF][PAL:2] Full Strength![N][PAL:3] Drink Einst's[N] Dynamite Drink[PAL:2] - [N] Improve your inventions![PAL:0][END]`