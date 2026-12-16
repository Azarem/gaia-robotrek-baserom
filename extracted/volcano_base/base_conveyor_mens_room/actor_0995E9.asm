---------------------------------------------

actor_0995E9 [
  actor < #01, #00, #49, #00, #00, {

  code_0995EE:
    COP [gate_flag] ( #$8087 )

  code_0995F2:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$00AC, &code_0995F2 )
    COP [branch_if_pad] ( #$0100, &code_09960B )
    COP [branch_if_pad] ( #$0200, &code_09960B )
    BRA code_0995F2
} >
]

code_09960B {
    COP [show_dialog] ( &string_099611 )
    BRA code_0995F2
}

string_099611 `[DEF]Please, [N]get out of here fast.[N]You'll be suspected![END]`