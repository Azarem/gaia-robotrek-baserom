---------------------------------------------

actor_07F32A [
  actor < #00, #00, #68, #00, #00, {

  code_07F32F:
    COP [gate_flag] ( #$80BC )
    COP [mark_resume]
    COP [branch_if_id_claimed] ( #4D, &code_07F33B )
    RTL 
} >
]

code_07F33B {
    COP [yield]
    COP [mask_input] ( #$FF50 )
    LDA $0ECE
    BNE code_07F33B
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_3] ( #28 )
    COP [delay_frames] ( #$0050 )
    COP [show_dialog] ( &string_07F35C )
    COP [set_flag] ( #$80BC )
    COP [destroy_self]
    RTL 
}

string_07F35C `[DEF][PAL:3]Nagisa:[N][PAL:0][NAM:0], you hear that?[N]Something's happened.[FIN]Go back to Rococo as[N]soon as you can.[N]Quickly![END]`