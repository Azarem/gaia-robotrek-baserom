?BANK 0A

?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0AD7CD [
  actor < #00, #00, #49, #00, #00, {

  code_0AD7D2:
    COP [solid_on]
    COP [set_interact] ( &code_0AD7E3 )

  code_0AD7D8:
    COP [wait_facing] ( &code_0AD7D8 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0AD7D8
} >
]

code_0AD7E3 {
    COP [branch_if_companions] ( #$0002, &code_0AD806 )
    COP [branch_if_flag] ( #$80FA, &code_0AD801 )
    COP [branch_if_flags] ( #$10E9, #$0004, &code_0AD7FC )
    COP [show_dialog] ( &string_0AD80B )
    RTL 
}

code_0AD7FC {
    COP [show_dialog] ( &string_0AD875 )
    RTL 
}

code_0AD801 {
    COP [show_dialog] ( &string_0AD8B4 )
    RTL 
}

code_0AD806 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}

string_0AD80B `[DEF]The computers in this[N]Fortress are all on[N]a network.[FIN]This is the [PAL:2]Mainframe[PAL:0].[N]Only Dr.G can enter[N]The Mainframe room.[END]`

string_0AD875 `[DEF]Dr.G hasn't come out of[N]the Computer...[N][PAU:1E]Something happen in there?[END]`

string_0AD8B4 `[DEF]I thought it had[N]failed again.[END]`