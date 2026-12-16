---------------------------------------------

actor_08AF9E [
  actor < #01, #00, #49, #00, #00, {

  code_08AFA3:
    COP [solid_on]
    COP [set_interact] ( &code_08AFB4 )

  code_08AFA9:
    COP [wait_facing] ( &code_08AFA9 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_08AFA9
} >
]

code_08AFB4 {
    COP [branch_if_flag] ( #$8150, &code_08AFD0 )
    COP [branch_if_flag] ( #$8139, &code_08AFD5 )
    COP [branch_if_flag] ( #$8138, &code_08AFCB )
    COP [show_dialog] ( &string_08AFDA )
    RTL 
}

code_08AFCB {
    COP [show_dialog] ( &string_08B04F )
    RTL 
}

code_08AFD0 {
    COP [show_dialog] ( &string_08B06F )
    RTL 
}

code_08AFD5 {
    COP [show_dialog] ( &string_08B0A1 )
    RTL 
}

string_08AFDA `[DEF]This is [N][PAL:2]Gateau[PAL:0].[N]All he can remember is[N]his name.[FIN]But he's a great engineer,[N]so he's helping us. We[N]all admit he's a better[N]engineer than we are.[END]`

string_08B04F `[DEF]Gateau?[N]He went somewhere[N]with Tira.[END]`

string_08B06F `[DEF]We didn't think we'd[N]get so much information[N]from a Scrap.[END]`

string_08B0A1 `[DEF]That Gateau![N]He's a hard worker![END]`