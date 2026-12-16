---------------------------------------------

actor_0ADF9A [
  actor < #00, #00, #49, #00, #00, {

  code_0ADF9F:
    COP [solid_on]
    COP [set_interact] ( &code_0ADFB9 )

  code_0ADFA5:
    COP [mark_resume]
    COP [wait_facing] ( &code_0ADFA5 )
    COP [wander_rect] ( #15, #18, #04, #03 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0ADFA5
} >
]

code_0ADFB9 {
    COP [show_dialog] ( &string_0ADFBE )
    RTL 
}

string_0ADFBE `[DEF][TPL:2]This is the Laser System[N]room. I will work on it,[FIN]but it will take some time.[N]Call the [TPL:0].[END]`