?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0CDE86 [
  actor < #00, #00, #69, #00, #01, {

  code_0CDE8B:
    COP [branch_if_flag] ( #$8146, &code_0CDE96 )
    LDA #$0100
    TRB $06
} >
]

code_0CDE96 {
    COP [set_interact] ( &code_0CDEBF )
    COP [branch_if_map] ( #$01B4, &code_0CDEBC )
    COP [branch_if_map] ( #$01B6, &code_0CDEB2 )
    COP [branch_if_map] ( #$01B7, &code_0CDEB8 )
    COP [set_flag] ( #$8001 )
    BRA code_0CDEBC
}

code_0CDEB2 {
    COP [set_flag] ( #$8002 )
    BRA code_0CDEBC
}

code_0CDEB8 {
    COP [set_flag] ( #$8003 )
}

code_0CDEBC {
    COP [mark_resume]
    RTL 
}

code_0CDEBF {
    COP [show_dialog] ( &string_0CDF5A )
    COP [choice_menu] ( #$0204, &code_list_0CDECA )
    RTL 
}

code_list_0CDECA [
  &code_0CDED4   ;00
  &code_0CDEDA   ;01
  &code_0CDEF6   ;02
  &code_0CDF0E   ;03
  &code_0CDF26   ;04
]

code_0CDED4 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    BRA code_0CDEBC
}

code_0CDEDA {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flags] ( #$4001, #$4002, #$8003, &code_0CDEBC )
    COP [set_flag] ( #$0001 )
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$0003 )
    BRA loc_0CDF3E
}

code_0CDEF6 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flag] ( #$8001, &code_0CDEBC )
    COP [set_flag] ( #$8001 )
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$0003 )
    BRA loc_0CDF3E
}

code_0CDF0E {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flag] ( #$8002, &code_0CDEBC )
    COP [set_flag] ( #$0001 )
    COP [set_flag] ( #$8002 )
    COP [set_flag] ( #$0003 )
    BRA loc_0CDF3E
}

code_0CDF26 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flag] ( #$8003, &code_0CDEBC )
    COP [set_flag] ( #$0001 )
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$8003 )
    BRA loc_0CDF3E

  loc_0CDF3E:
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #1B )
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_3] ( #1F )
    LDA #$003C
    STA $30
    COP [camera_y_shake]
    COP [unmask_input] ( #$FF50 )
    JMP $&code_0CDEBC
}

string_0CDF5A `[POS:2,4][BOX:3,6,0]To?[N][N] B1F[N] 2F[N] 3F[N] 4F`