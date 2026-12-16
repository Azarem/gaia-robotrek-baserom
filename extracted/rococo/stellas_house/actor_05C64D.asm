---------------------------------------------

actor_05C64D [
  actor < #00, #00, #49, #20, #00, {

  code_05C652:
    COP [set_interact] ( &code_05C682 )
    COP [set_focus_bind] ( #$804A, &code_05C670 )

  code_05C65C:
    COP [resume_deferred_interact]
    COP [wait_facing] ( &code_05C65C )
    COP [wander_rect] ( #22, #2B, #11, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05C65C
} >
]

code_05C670 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_05CACE )
    COP [unmask_input] ( #$FF50 )
    BRA code_05C65C
}

code_05C682 {
    COP [branch_if_companions] ( #$0002, &code_05C6E2 )
    COP [branch_if_flag] ( #$80CE, &code_05C6DD )
    COP [branch_if_flag] ( #$80BC, &code_05C6E7 )
    COP [branch_if_flag] ( #$8027, &code_05C6D8 )
    COP [branch_if_flag] ( #$8021, &code_05C6D3 )
    COP [branch_if_flag] ( #$8024, &code_05C6CE )
    COP [branch_if_flags] ( #$201E, #$0011, &code_05C6C0 )
    COP [show_dialog] ( &string_05C6EC )
    COP [set_interact] ( &code_05C6BB )
    COP [set_flag] ( #$8011 )
    RTL 
}

code_05C6BB {
    COP [show_dialog] ( &string_05C76D )
    RTL 
}

code_05C6C0 {
    COP [show_dialog] ( &string_05C7DC )
    COP [set_interact] ( &code_05C6C9 )
    RTL 
}

code_05C6C9 {
    COP [show_dialog] ( &string_05C844 )
    RTL 
}

code_05C6CE {
    COP [show_dialog] ( &string_05C878 )
    RTL 
}

code_05C6D3 {
    COP [show_dialog] ( &string_05C905 )
    RTL 
}

code_05C6D8 {
    COP [show_dialog] ( &string_05C95D )
    RTL 
}

code_05C6DD {
    COP [show_dialog] ( &string_05CA63 )
    RTL 
}

code_05C6E2 {
    COP [show_dialog] ( &string_05CAFA )
    RTL 
}

code_05C6E7 {
    COP [show_dialog] ( &string_05C9F4 )
    RTL 
}

string_05C6EC `[DEF][DLY:1]Oh.[N][PAU:1E]You're the young inventor[N]who moved in next door.[N]Young, but distinguished.[FIN]Tell me if there's[N]anything I can do![N]You're such a hard[N]worker, I'm on your side.[DLY:0][END]`

string_05C76D `[DEF][DLY:1]Did you hear about the[N]Mayor. After his pretty[N]secretary started,[N]he stopped working.[FIN]He's troublesome.[N]Don't grow up to[N]be like him![DLY:0][END]`

string_05C7DC `[DEF][DLY:1]Did you meet an[N]inventor at the Mayor's[N]office?[FIN]How is he? Not many[N]celebrities come to[N]this town. The Mayor[N]must be excited.[DLY:0][END]`

string_05C844 `[DEF][DLY:1]Is the inventor really[N]really that famous?[N]I know people in[N]show business.[DLY:0][END]`

string_05C878 `[DEF][DLY:1]Oh, sonny. Have you[N]heard? Some children from[N]the town got lost in[N]the riverside cave.[FIN]I wonder if they're safe.[N]When I think of[N]how their mothers[N]worry, I pity them.[DLY:0][END]`

string_05C905 `[DEF][DLY:6]...[DLY:1]Hey, kid![N]I heard you did a good job![FIN]You're still small, but[N]you do your best.[N]Great, great.[N]Keep it up![DLY:0][END]`

string_05C95D `[DEF][DLY:1]Oh, sonny![N]Good timing![N]Do you know?[FIN]There's been some[N]guys dressed in black[N]hanging around near[N]your father's house.[FIN]Is he in some[N]kind of trouble?[N]You should check on[N]him once in a while.[DLY:0][END]`

string_05C9F4 `[DEF][DLY:1]Have you heard? Are the[N]rumors true? You must've[N]had a hard time[N]all by yourself.[FIN]But you should surrender.[N]Do you want me[N]to go with you?[DLY:0][END]`

string_05CA63 `[DEF][DLY:1]Oh, I heard you're[N]innocent! You discovered[N]the Mayor was a fake.[N]Isn't that right?[FIN]It must have been[N]hard for you.[N]I was moved to tears.[DLY:0][END]`

string_05CACE `[DEF][DLY:1]Oh, I was surprised.[N]I'm not very brave.[N]Don't scare me![DLY:0][END]`

string_05CAFA `[DEF][DLY:1]Oh, a friendly little[N]mouse. Are you hungry?[DLY:0][END]`