?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04BDD4 [
  actor < #00, #00, #68, #00, #00, {

  code_04BDD9:
    COP [gate_flag] ( #$8116 )
    COP [gate_flag] ( #$01C0 )
    SEP #$20
    PHX 
    LDX #$0018
    LDY #$&chunk_008000.code_0095CF
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    COP [mark_resume]
    COP [branch_if_flag] ( #$8601, &code_04BE07 )
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
} >
]

code_04BE07 {
    COP [set_flag] ( #$8116 )
    COP [destroy_self]
    RTL 
}