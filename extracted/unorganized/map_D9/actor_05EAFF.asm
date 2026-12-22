?BANK 05

?INCLUDE 'chunk_038000'

---------------------------------------------

actor_05EAFF [
  actor < #01, #00, #49, #00, #00, {

  code_05EB04:
    COP [gate_flag_expr] ( #$10CA, #$80CD )
    COP [encounter_gate] ( #$0000, #$0001, @code_05EB34, @code_05EB23 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [set_interact] ( &code_05EB5C )
    BRA code_05EB29
} >
]

code_05EB23 {
    COP [solid_on]
    COP [set_interact] ( &code_05EB6D )
}

code_05EB29 {
    COP [wait_facing] ( &code_05EB29 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05EB29
}

code_05EB34 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_05EC33 )

  loc_05EB44:
    COP [walk_to_y] ( #04, #01, #1F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05EB44

  loc_05EB51:
    COP [set_flag] ( #$80CD )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_05EB5C {
    COP [branch_if_companions] ( #$0002, &code_05EB77 )
    COP [branch_if_flag] ( #$00C8, &code_05EB72 )
    COP [show_dialog] ( &string_05EB7C )
    RTL 
}

code_05EB6D {
    COP [show_dialog] ( &string_05EBDD )
    RTL 
}

code_05EB72 {
    COP [show_dialog] ( &string_05EC05 )
    RTL 
}

code_05EB77 {
    COP [show_dialog] ( &string_05EC6B )
    RTL 
}

string_05EB7C `[DEF][TPL:4][NAM:0], ready?[N]Let's take the dog in[N]and talk to the Mayor.[FIN]If he's the real Mayor[N]he'll make quite[N]a fuss when the dog[N]comes near![END]`

string_05EBDD `[DEF][TPL:4]What's wrong?![N]Are you chicken?![N]Go for it, [NAM:0]![END]`

string_05EC05 `[DEF][TPL:4]Wait... What's[N]happened to the dog?![N]Don't tell me he's gone![END]`

string_05EC33 `[DFT][TPL:4][DLY:1]We did it!! A scoop![N][DLY:0]This won't do![N]I must write an article![END]`

string_05EC6B `[DEF]Wha...What's a mouse[N]doing here!![N]This is important,[N]get out!![END]`