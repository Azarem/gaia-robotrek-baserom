?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CE841 [
  actor < #01, #00, #68, #00, #00, {

  code_0CE846:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #05, #01, &code_0CE84F )
    RTL 
} >
]

code_0CE84F {
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [mark_resume]
    RTL 
}