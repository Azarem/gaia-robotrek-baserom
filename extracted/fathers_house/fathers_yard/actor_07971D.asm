---------------------------------------------

actor_07971D [
  actor < #00, #00, #69, #80, #00, {

  code_079722:
    COP [set_interact] ( &code_079729 )

  loc_079726:
    COP [mark_resume]
    RTL 
} >
]

code_079729 {
    COP [queue_player_script] ( #09, &code_07972F )
    RTL 
}

code_07972F {
    COP [branch_if_flag] ( #$80BC, &code_079753 )
    COP [branch_if_flag] ( #$8169, &code_07974D )
    COP [branch_if_flag] ( #$8027, &code_079747 )
    COP [show_dialog] ( &string_079759 )
    BRA loc_079726
}

code_079747 {
    COP [show_dialog] ( &string_079775 )
    BRA loc_079726
}

code_07974D {
    COP [show_dialog] ( &string_07978E )
    BRA loc_079726
}

code_079753 {
    COP [show_dialog] ( &string_0797B1 )
    BRA loc_079726
}

string_079759 `[DEF][N] In the nest is[N] a small egg.[END]`

string_079775 `[DEF][N] A young bird is hatching.[END]`

string_07978E `[DEF][N] The baby bird[N] spreads its wings.[END]`

string_0797B1 `[DEF][N] Looks like the little[N] bird has left the nest.[END]`