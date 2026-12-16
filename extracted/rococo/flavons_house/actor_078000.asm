---------------------------------------------

actor_078000 [
  actor < #00, #00, #49, #00, #00, {

  code_078005:
    COP [solid_on]
    COP [set_interact] ( &code_078071 )
    COP [branch_if_flag] ( #$007F, &code_07802B )
    COP [branch_if_flags] ( #$107F, #$0169, &code_07804A )

  code_078019:
    COP [wait_facing] ( &code_078019 )
    COP [wander_rect] ( #00, #3D, #00, #3D )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_078019
} >
]

code_07802B {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_07816E )
    COP [delay_frames] ( #$003C )
    COP [request_map] ( #$006D, #06, #00, #08, #0B )
    COP [mark_resume]
    RTL 
}

code_07804A {
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_07820D )
    COP [set_flag] ( #$8169 )
    COP [unmask_input] ( #$FF50 )

  code_078066:
    COP [wait_facing] ( &code_078066 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_078066
}

code_078071 {
    COP [branch_if_companions] ( #$0002, &code_078089 )
    COP [branch_if_flags] ( #$10C2, #$00CD, &code_078084 )
    COP [show_dialog] ( &string_07808E )
    RTL 
}

code_078084 {
    COP [show_dialog] ( &string_0780CA )
    RTL 
}

code_078089 {
    COP [show_dialog] ( &string_07830A )
    RTL 
}

string_07808E `[DEF][TPL:F]Talk to me when you're[N]troubled. I'm older and[N]more experienced.[END]`

string_0780CA `[DEF][TPL:F][NAM:0],[N]I heard the rumor[N]about the Tetron.[FIN]It's odd the[N]Mayor is after the[N]Tetron. I think[N]this Mayor is a fake.[FIN]His [PAL:2]weakness[PAL:0]...[N]Do you know what it is?[FIN]If we used it[N]we could expose him[N]for what he is.[END]`

string_07816E `[DEF][TPL:F]At last I've calmed down[N]enough to talk.[FIN]First we have to talk[N]about your father...[N][PAU:1E]OK, [NAM:0]?[N]Calm down and listen.[FIN]A few days ago...[FIN]Your father and I[N]left on a journey.[N]We were looking for the[N][TPL:0].[END]`

string_07820D `[DEF][TPL:F]While looking I lost[N]sight of your father.[N]I couldn't find him...[FIN]I feel that the[N][TPL:0] he was[N]looking for is the key[N]to his whereabouts...[FIN]Long ago I went to the[N][PAL:2]South Isle[PAL:0].[FIN]There was a statue[N]there with a strange[N]stone embedded in it.[FIN]Unfortunately, I never[N]got to see it...[N][PAU:28]Maybe it was a[N][TPL:0], I don't know.[END]`

string_07830A `[DEF]Oh, a mouse.[N]A friendly little mouse.[END]`