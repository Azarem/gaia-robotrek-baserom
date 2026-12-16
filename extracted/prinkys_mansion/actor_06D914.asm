---------------------------------------------

actor_06D914 [
  actor < #00, #00, #69, #80, #00, {

  code_06D919:
    COP [set_interact] ( &code_06D920 )
    COP [mark_resume]
    RTL 
} >
]

code_06D920 {
    COP [branch_if_map] ( #$0046, &code_06D957 )
    COP [branch_if_map] ( #$005E, &code_06D952 )
    COP [branch_if_map] ( #$0068, &code_06D94D )
    COP [branch_if_map] ( #$0067, &code_06D948 )
    COP [branch_if_map] ( #$006A, &code_06D943 )
    COP [show_dialog] ( &string_06D96C )
    RTL 
}

code_06D943 {
    COP [show_dialog] ( &string_06D99A )
    RTL 
}

code_06D948 {
    COP [show_dialog] ( &string_06D9B4 )
    RTL 
}

code_06D94D {
    COP [show_dialog] ( &string_06D9E0 )
    RTL 
}

code_06D952 {
    COP [show_dialog] ( &string_06DA07 )
    RTL 
}

code_06D957 {
    COP [show_dialog] ( &string_06D95C )
    RTL 
}

string_06D95C `[DEF][N] Clock Tower[N][END]`

string_06D96C `[DEF][N] The future is[N] not decided,[N] it is to be made.[END]`

string_06D99A `[DEF][N] Clock Tick Dolls' Room[END]`

string_06D9B4 `[DEF][N] He who gains time wins,[N] he who loses it fails.[END]`

string_06D9E0 `[DEF][N] Time is hard to find,[N] but easy to lose.[END]`

string_06DA07 `[DEF][N] Breaker Room Entrance[END]`