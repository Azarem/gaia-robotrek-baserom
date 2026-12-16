---------------------------------------------

actor_058000 [
  actor < #00, #00, #69, #00, #01, {

  code_058005:
    COP [set_interact] ( &code_05801C )
    COP [branch_if_flag] ( #$00CE, &code_058019 )
    COP [branch_if_flag] ( #$8601, &code_058019 )
    COP [set_flag] ( #$81C0 )
} >
]

code_058019 {
    COP [mark_resume]
    RTL 
}

code_05801C {
    COP [queue_player_script] ( #00, #$0000 )
    RTL 
}