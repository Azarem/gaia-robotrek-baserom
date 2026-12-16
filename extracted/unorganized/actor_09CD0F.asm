---------------------------------------------

actor_09CD0F [
  actor < #00, #00, #68, #00, #00, {

  code_09CD14:
    COP [gate_flag_expr] ( #$114D, #$814F )
    COP [branch_if_flag] ( #$8151, &code_09CD43 )
    STZ $30
    COP [screen_shake] ( #04, #04, #20, #E0, #70, #70, #20, #E0, #70, #70 )
    COP [delay_frames] ( #$0020 )
    STZ $30
    COP [screen_shake] ( #04, #04, #20, #E0, #20, #C0, #20, #E0, #70, #70 )
    COP [mark_resume]
    RTL 
} >
]

code_09CD43 {
    STZ $30
    COP [screen_shake] ( #01, #10, #20, #E0, #20, #C0, #20, #E0, #20, #C0 )
    LDA #$0001
    STA $30
    COP [camera_scroll_await] ( #$0005, #04, #04, #20, #E0, #70, #70 )
    COP [set_flag] ( #$8006 )
    COP [destroy_self]
    RTL 
}