?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0CDF77 [
  actor < #00, #00, #69, #00, #01, {

  code_0CDF7C:
    COP [set_interact] ( &code_0CDF8F )
    COP [branch_if_map] ( #$01B3, &code_0CDF88 )
    BRA code_0CDF8C
} >
]

code_0CDF88 {
    COP [set_flag] ( #$8001 )
}

code_0CDF8C {
    COP [mark_resume]
    RTL 
}

code_0CDF8F {
    COP [show_dialog] ( &string_0CDFDF )
    COP [choice_menu] ( #$0202, &code_list_0CDF9A )
    RTL 
}

code_list_0CDF9A [
  &code_0CDFA0   ;00
  &code_0CDFA6   ;01
  &code_0CDFB6   ;02
]

code_0CDFA0 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    BRA code_0CDF8C
}

code_0CDFA6 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flag] ( #$0001, &code_0CDF8C )
    COP [set_flag] ( #$0001 )
    BRA loc_0CDFC4
}

code_0CDFB6 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [branch_if_flag] ( #$8001, &code_0CDF8C )
    COP [set_flag] ( #$8001 )

  loc_0CDFC4:
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #1B )
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_3] ( #1F )
    LDA #$003C
    STA $30
    COP [camera_y_shake]
    COP [unmask_input] ( #$FF50 )
    BRA code_0CDF8C
}

string_0CDFDF `[POS:2,4][BOX:3,4,0]To?[N][N] 4F[N] 5F`