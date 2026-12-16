?BANK 0A

?INCLUDE 'actor_0A919B'

---------------------------------------------

actor_0A8C3E [
  actor < #00, #00, #49, #00, #00, {

  code_0A8C43:
    COP [branch_if_flag] ( #$835C, &code_0A8C5C )
    COP [set_interact] ( &code_0A8CE4 )
    COP [solid_on]

  code_0A8C4F:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A8C4F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0A8C4F
} >
]

code_0A8C5C {
    COP [teleport_xy_facing] ( #17, #0E, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_0A8CFC )

  code_0A8C67:
    COP [wait_facing] ( &code_0A8C67 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$818E, &code_0A8C67 )
    COP [branch_if_flag] ( #$8001, &code_0A8C67 )
    COP [branch_if_at_xy_facing] ( #18, #14, #FF, &code_0A8C85 )
    BRA code_0A8C67
}

code_0A8C85 {
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [camera_scroll] ( #00, #00, #FA, #03 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0A8FF0 )
    COP [branch_if_counter] ( #82, #$5000, &code_0A8CA7 )
    BRA loc_0A8CD3
}

code_0A8CA7 {
    LDA $7E4224
    STA $0B86
    COP [show_dialog] ( &string_0A903D )
    COP [set_flag] ( #$8005 )
    COP [camera_return] ( #07 )
    COP [delay_frames] ( #$0078 )
    COP [camera_scroll] ( #00, #00, #FA, #07 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0A906F )
    COP [set_flag] ( #$0005 )
    COP [set_flag] ( #$81A9 )

  loc_0A8CD3:
    COP [show_dialog] ( &string_0A90EC )
    COP [camera_return] ( #03 )
    COP [set_flag] ( #$8001 )
    COP [set_flag] ( #$818E )
    BRA code_0A8C67
}

code_0A8CE4 {
    COP [branch_if_companions] ( #$0002, &actor_0A919B.code_0A9269 )
    COP [branch_if_counter] ( #82, #$9000, &code_0A8D71 )
    COP [show_dialog] ( &string_0A8D76 )
    COP [choice_menu] ( #$0202, &code_list_0A8D12 )
    RTL 
}

code_0A8CFC {
    COP [branch_if_companions] ( #$0002, &actor_0A919B.code_0A9269 )
    COP [branch_if_flag] ( #$818E, &code_0A8D0D )
    COP [show_dialog] ( &string_0A8F7B )
    RTL 
}

code_0A8D0D {
    COP [show_dialog] ( &string_0A8FC1 )
    RTL 
}

code_list_0A8D12 [
  &code_0A8D18   ;00
  &code_0A8D1F   ;01
  &code_0A8D18   ;02
]

code_0A8D18 {
    COP [show_dialog] ( &string_0A8E6A )
    JMP $&code_0A8C4F
}

code_0A8D1F {
    LDA $7E4224
    STA $0B86
    COP [show_dialog] ( &string_0A8DF1 )
    COP [choice_menu] ( #$0004, &code_list_0A8D31 )
    RTL 
}

code_list_0A8D31 [
  &code_0A8D18   ;00
  &code_0A8D3B   ;01
  &code_0A8D4B   ;02
  &code_0A8D5B   ;03
  &code_0A8D18   ;04
]

code_0A8D3B {
    COP [spend_gp] ( #$0010, &code_0A8D6B )
    COP [show_dialog] ( &string_0A8EA5 )
    COP [set_counter] ( #82, #$0010 )
    RTL 
}

code_0A8D4B {
    COP [spend_gp] ( #$0100, &code_0A8D6B )
    COP [show_dialog] ( &string_0A8EB4 )
    COP [set_counter] ( #82, #$0100 )
    RTL 
}

code_0A8D5B {
    COP [spend_gp] ( #$1000, &code_0A8D6B )
    COP [show_dialog] ( &string_0A8ED4 )
    COP [set_counter] ( #82, #$1000 )
    RTL 
}

code_0A8D6B {
    COP [show_dialog] ( &string_0A8EFB )
    BRA code_0A8D1F
}

code_0A8D71 {
    COP [show_dialog] ( &string_0A8F31 )
    RTL 
}

string_0A8D76 `[DEF]If we build a house for[N]the Mayor, the town will[N]really move forward.[FIN]Would you like to donate[N]to build a new town?[N] Sure, gladly.[N] Not me!`

string_0A8DF1 `[CLR][NAM:0] has given[N][NUM:4,B86]GP so far.[N]The minimum is 10 GP.[N]How much will you give?[FIN][PAL:2] 10 GP[PAL:0][N][PAL:2] 100 GP[PAL:0][N] Maximum[PAL:2] 1000 GP[PAL:0][N] Too much?`

string_0A8E6A `[CLR]...I see.[N]We'll accept money until[N]the Mayor's house[N]is finished.[END]`

string_0A8EA5 `[CLR]OK, [PAL:2]10 GP[JMP:&string_0A8EB4+M]`

string_0A8EB4 `[CLR]OK, [PAL:2]100 GP[::][PAL:0].[N]Thanks for your support.[END]`

string_0A8ED4 `[CLR]What? [PAU:1E][PAL:2]1000 GP[PAL:0]?[N][PAU:1E]Thank you for[N]your support![END]`

string_0A8EFB `[CLR]Uhmmm...[N][PAU:1E]Thanks, but you don't[N]look like you[N]have much money...[NXT]`

string_0A8F31 `[DEF]Money? We've[N]collected a lot, but[N]we've reached our goal.[N]Thanks for your support.[END]`

string_0A8F7B `[DEF]There's going to be a[N]ribbon-cutting ceremony.[N]Wait on the other side[N]of the bridge.[END]`

string_0A8FC1 `[DEF]OK, all finished.[N]This is the beginning[N]of a real town![END]`

string_0A8FF0 `[DF2]The Mayor's house is[N]finally finished! It will[N]be a symbol of the[N]progress of our town.[NXT]`

string_0A903D `[DF2]There's someone who[N]gave a lot of money[N]over there.[N][PAL:2][NAM:0][PAL:0].[END]`

string_0A906F `[DF2][NAM:0] has given [N][NUM:4,B86] GP [N]all together.[FIN][NAM:0] gave so much,[FIN]The town committee has[N]decided to erect a [N][PAL:2]Statue of [NAM:0]   [PAL:0][N]in the square.[NXT]`

string_0A90EC `[DF2]The Town Committee will[N]prepare for an election.[N]Then the Mayor's house[N]will be functional.[FIN]We ask for everyone's[N]cooperation. Now [N][PAU:1E]a [PAL:2]Memorial Photo[PAL:0][N]will be taken.[FIN]Gather in front of[N]the Mayor's house.[END]`