---------------------------------------------

actor_09963A [
  actor < #00, #00, #49, #80, #00, {

  code_09963F:
    COP [gate_flag_expr] ( #$1093, #$80A6 )
    COP [solid_on]
    COP [set_interact] ( &code_099656 )

  code_09964B:
    COP [wait_facing] ( &code_09964B )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_09964B
} >
]

code_099656 {
    COP [branch_if_rel_xy_facing] ( #00, #FD, #FF, &code_099684 )
    COP [branch_if_flag] ( #$80A1, &code_09966C )
    COP [show_dialog] ( &string_099689 )
    COP [show_dialog] ( &string_0996BE )
    RTL 
}

code_09966C {
    COP [branch_if_flag] ( #$80A4, &code_09967F )
    COP [show_dialog] ( &string_099689 )
    COP [show_dialog] ( &string_099700 )
    COP [set_flag] ( #$80A4 )
    RTL 
}

code_09967F {
    COP [show_dialog] ( &string_0997F2 )
    RTL 
}

code_099684 {
    COP [show_dialog] ( &string_09981F )
    RTL 
}

string_099689 `[DEF]Hey. Be quiet...[DLY:6]...[N][DLY:0][PAU:3C]Aren't you [NAM:0]?[N][PAU:1E]I'm Kotetsu.[NXT]`

string_0996BE `[DEF]What? What am I doing?[N][PAU:1E]Having lunch. Can't fight[N]on an empty stomach.[END]`

string_099700 `[DEF]What? Looking for the[N]Chief?[N][PAU:3C]You're crazy. There's some[N]kind of trick here.[FIN]There are hidden doors[N]and traps.[N][PAL:2]Chameleon Glasses[PAL:0] will[N]help you see them.[FIN]Of course, I have some.[N][PAU:28]What?[PAU:14] You want some?[N][PAU:14]A good life isn't[N]given to you,[N]you have to earn it...[FIN]But the [PAL:2]R & D[PAL:0] is[N]making them.[FIN][JMP:&string_0997F2+M]`

string_0997F2 `[DEF][TPL:3][::][PAL:2]R & D[PAL:0] is → from [N]here. But it's hard[N]to get in.[END]`

string_09981F `[DEF][PAL:2]Mama's Homemade Meatloaf[PAL:0]![N]With all the trimmings.[N][PAU:1E]What?[PAU:14] You don't have any?[END]`