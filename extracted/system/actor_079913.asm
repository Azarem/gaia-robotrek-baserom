---------------------------------------------

actor_079913 [
  actor < #00, #00, #69, #80, #00, {

  code_079918:
    COP [set_interact] ( &code_07991F )
    COP [mark_resume]
    RTL 
} >
]

code_07991F {
    COP [branch_if_map] ( #$001C, &code_07997A )
    COP [branch_if_map] ( #$001D, &code_07997A )
    COP [branch_if_map] ( #$0075, &code_07997F )
    COP [branch_if_map] ( #$00E7, &code_079975 )
    COP [branch_if_map] ( #$0079, &code_07996B )
    COP [branch_if_map] ( #$0078, &code_079966 )
    COP [branch_if_map] ( #$0160, &code_079970 )
    COP [branch_if_map] ( #$0146, &code_079970 )
    COP [branch_if_map] ( #$0147, &code_079970 )
    COP [branch_if_map] ( #$0148, &code_079970 )
    COP [branch_if_map] ( #$0149, &code_079970 )
    COP [show_dialog] ( &string_0799E4 )
    RTL 
}

code_079966 {
    COP [show_dialog] ( &string_079A0F )
    RTL 
}

code_07996B {
    COP [show_dialog] ( &string_079A32 )
    RTL 
}

code_079970 {
    COP [show_dialog] ( &string_079A5C )
    RTL 
}

code_079975 {
    COP [show_dialog] ( &string_079A76 )
    RTL 
}

code_07997A {
    COP [show_dialog] ( &string_079984 )
    RTL 
}

code_07997F {
    COP [show_dialog] ( &string_0799D0 )
    RTL 
}

string_079984 `[DEF] Hacker monsters are[N] lurking about. Unless you[N] have to, Keep out![N]      Rococo Police[END]`

string_0799D0 `[DEF][N][PAL:2] There's no one here![PAL:0][END]`

string_0799E4 `[DEF][N] Fisherman's House[N] 30 Years Experience![END]`

string_079A0F `[DEF][N] South Isle is a[N] great place! Welcome!![END]`

string_079A32 `[DEF][N] South Isle Tool Shop[N] 25 Years Experience![END]`

string_079A5C `[DEF][N] Danger! Do Not Enter!![END]`

string_079A76 `[DEF] Welcome to[N]          Hacker Island.[N][PAL:2] Air Base[PAL:0] is[N] over the mountain.[END]`