---------------------------------------------

actor_06B72D [
  actor < #00, #00, #68, #00, #00, {

  code_06B732:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_06B73B )
    RTL 
} >
]

code_06B73B {
    COP [delay_frames] ( #$0078 )
    COP [branch_if_flags] ( #$2078, #$0001, &code_06B752 )
    COP [show_dialog] ( &string_06B75D )
    COP [set_flag] ( #$8002 )
    COP [destroy_self]
    RTL 
}

code_06B752 {
    COP [show_dialog] ( &string_06B7C4 )
    COP [set_flag] ( #$8002 )
    COP [destroy_self]
    RTL 
}

string_06B75D `[DEF][PAL:3]Tee hee hee.[N][PAU:1E]Welcome, sonny.[N]Mamurana turned you[N]into a doll, too?[FIN]But Mamurana is[N]very busy...[N]Get out.[END]`

string_06B7C4 `[DEF][PAL:3]Back again? Fool![N][PAU:1E]Give up! You're no[N]match for me![N]No one is![PAL:0][END]`