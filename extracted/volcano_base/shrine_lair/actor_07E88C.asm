---------------------------------------------

actor_07E88C [
  actor < #00, #00, #68, #00, #00, {

  code_07E891:
    COP [gate_flag] ( #$809F )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_07E8A8 )
    COP [set_flag] ( #$809F )
    COP [destroy_self]
    RTL 
} >
]

string_07E8A8 `[DEF]I've never seen this metal[N]before! And the stone in[N]this chest! It's the[N]source of the Energy![FIN]Ah...[PAU:A]But...[PAU:A]But[N]this [TPL:1A] - how can it[N]be moved!? I want to[N]see it move![END]`