?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CE856 [
  actor < #02, #00, #68, #00, #00, {

  code_0CE85B:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #05, #01, &code_0CE864 )
    RTL 
} >
]

code_0CE864 {
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [mark_resume]
    RTL 
}