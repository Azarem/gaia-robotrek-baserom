?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CE86B [
  actor < #03, #00, #68, #00, #00, {

  code_0CE870:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #05, #01, &code_0CE879 )
    RTL 
} >
]

code_0CE879 {
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [mark_resume]
    RTL 
}