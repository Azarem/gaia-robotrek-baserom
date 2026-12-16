---------------------------------------------

actor_06BE6E [
  actor < #00, #00, #68, #00, #00, {

  code_06BE73:
    COP [gate_flag] ( #$817F )
    COP [branch_if_flag] ( #$807B, &code_06BEB3 )

  loc_06BE7D:
    COP [yield]
    COP [branch_if_flag] ( #$807B, &code_06BEA9 )
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06BE8E )
    BRA loc_06BE7D
} >
]

code_06BE8E {
    COP [mask_input] ( #$FF50 )
    COP [camera_scroll] ( #00, #00, #FC, #01 )
    COP [delay_frames] ( #$0050 )
    COP [set_flag] ( #$8005 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$807B, &code_06BEA9 )
    RTL 
}

code_06BEA9 {
    COP [camera_return] ( #01 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_06BEB3 {
    COP [yield]
    COP [branch_if_flag] ( #$017E, &code_06BEB3 )
    COP [branch_if_at_xy_facing] ( #17, #1C, #FF, &code_06BEC8 )
    COP [solid_on_at] ( #00, #13 )
    BRA code_06BEB3
}

code_06BEC8 {
    COP [branch_if_pad_clear] ( #$0400, &code_06BEB3 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8006 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06BEF9 )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$0006 )
    COP [delay_frames] ( #$003C )
    COP [solid_off_at] ( #00, #13 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$817F )
    COP [destroy_self]
    RTL 
}

string_06BEF9 `[DFT]How was it, Igor?[N][PAU:1E]He is a reliable kid.[FIN][PAL:2]Sir, [PAU:1E]I'm shocked.[N][PAU:1E]I was having trouble[N]with that doll, but...[FIN][PAL:0]Finally this house will[N]have the right time.[N][PAU:1E]I can keep my promise[N]to Rask, and rest.[END]`