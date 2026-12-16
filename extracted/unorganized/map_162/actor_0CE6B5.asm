?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CE6B5 [
  actor < #00, #00, #68, #00, #00, {

  code_0CE6BA:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8008, &code_0CE6C3 )
    RTL 
} >
]

code_0CE6C3 {
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0009 )
    COP [gosub] ( &actor_0CECF0.code_0CED68 )
    COP [destroy_self]
    RTL 
}