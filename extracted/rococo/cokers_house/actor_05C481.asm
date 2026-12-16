---------------------------------------------

actor_05C481 [
  actor < #00, #00, #49, #20, #00, {

  code_05C486:
    COP [set_interact] ( &code_05C4AE )

  code_05C48A:
    COP [solid_on]
    COP [wait_facing] ( &code_05C48A )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_05C48A

  code_05C497:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_05C49B:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #0B, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_05C49B

  loc_05C4A8:
    LDX $02C4
    MVP #$80, #$DC
} >
]

code_05C4AE {
    COP [branch_if_companions] ( #$0002, &code_05C4D9 )
    COP [branch_if_focus_id] ( #56, &code_05C4BE )
    COP [show_dialog] ( &string_05C4E3 )
    RTL 
}

code_05C4BE {
    COP [branch_if_flag] ( #$8188, &code_05C4D4 )
    COP [branch_if_flag] ( #$80BC, &code_05C4CF )
    COP [show_dialog] ( &string_05C4F1 )
    RTL 
}

code_05C4CF {
    COP [show_dialog] ( &string_05C511 )
    RTL 
}

code_05C4D4 {
    COP [show_dialog] ( &string_05C58A )
    RTL 
}

code_05C4D9 {
    COP [show_dialog] ( &string_05C4EA )
    COP [set_resume] ( @code_05C497 )
    RTL 
}

string_05C4E3 `[DEF]Meow?[END]`

string_05C4EA `[DEF]Whew![END]`

string_05C4F1 `[DEF]My master is worried[N]about her son. Meow.[END]`

string_05C511 `[DEF]My master's son[N]eloped with Mr.Pops's[N]daughter. Meow.[FIN]My master has worried so[N]much she's gotten sick.[N]I can only encourage her.[N]It's frustrating. Meow![END]`

string_05C58A `[DEF]When my master[N]is happy, I'm happy, too.[N]Meow.[END]`