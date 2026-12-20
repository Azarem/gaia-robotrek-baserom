---------------------------------------------

actor_058219 [
  actor < #00, #00, #69, #80, #00, {

  code_05821E:
    COP [set_interact] ( &code_058225 )
    COP [mark_resume]
    RTL 
} >
]

code_058225 {
    COP [switch_counter] ( #01, #03, &code_058255, &code_05825F, &code_05825A )
    COP [branch_if_flag] ( #$8021, &code_058250 )
    COP [branch_if_flag] ( #$8024, &code_05824B )
    COP [branch_if_flag] ( #$8020, &code_058246 )
    COP [show_dialog] ( &string_058337 )
    RTL 
}

code_058246 {
    COP [show_dialog] ( &string_05838C )
    RTL 
}

code_05824B {
    COP [show_dialog] ( &string_0583CD )
    RTL 
}

code_058250 {
    COP [show_dialog] ( &string_058411 )
    RTL 
}

code_058255 {
    COP [show_dialog] ( &string_0582D3 )
    RTL 
}

code_05825A {
    COP [show_dialog] ( &string_05829B )
    RTL 
}

code_05825F {
    COP [branch_if_flag] ( #$80D2, &code_058296 )
    COP [branch_if_flag] ( #$8169, &code_058291 )
    COP [branch_if_flag] ( #$8027, &code_05828C )
    COP [branch_if_flag] ( #$8021, &code_058287 )
    COP [branch_if_flag] ( #$8024, &code_058282 )
    COP [show_dialog] ( &string_058489 )
    RTL 
}

code_058282 {
    COP [show_dialog] ( &string_058580 )
    RTL 
}

code_058287 {
    COP [show_dialog] ( &string_058652 )
    RTL 
}

code_05828C {
    COP [show_dialog] ( &string_05871B )
    RTL 
}

code_058291 {
    COP [show_dialog] ( &string_0587D8 )
    RTL 
}

code_058296 {
    COP [show_dialog] ( &string_0588CA )
    RTL 
}

string_05829B `[DEF][PAL:2]   Crispy Shop[N][N] A tool shop to make[N] life easier.[PAL:0][END]`

string_0582D3 `[DEF]“Recently [PAL:2]Hackers[PAL:0][N] have been seen near[N] here.[FIN] Report any suspicious[N] persons! [N][N]            Rococo Police”[END]`

string_058337 `[DEF][PAL:2] “Town Office Update:[N] Because of the earthquake,[N] there may be landslides[N] near the river. Beware!”[END]`

string_05838C `[DEF][PAL:2] “Town Office Update:[N] The inventor, Einst, to[N] meet with Mayor to talk[N] about Hacker problem.”[END]`

string_0583CD `[DEF][PAL:2] “ATTENTION”[N] Some children playing by[N] the river have gotten[N] lost. Please help.[END]`

string_058411 `[DEF][PAL:2] “Town Office Update”[FIN] The lost children were[N] returned safely thanks[N] to [NAM:0],[N] the inventor from Rococo.[FIN] Now [NAM:0] will receive[N] a reward from[N] the Mayor.[END]`

string_058489 `[DEF]“Hello. I'm Mint.[N] Rumor has it the Mayor[N] spends all his time with[N] the new secretary.[FIN] He's always trying to[N] impress her.[N] Even though he's old[N] enough to be her father![FIN] The Mayor has a[N] reputation as a ham.[N] I wonder if he knows?[FIN] Cheer up, Mr.Mayor!”[N][N][N]      Mint, Rococo Reporter[END]`

string_058580 `[DEF]“Hello. I'm Mint.[N] It's terrible,[N] this business about[N] the lost children![FIN] Rumor has it the Mayor[N] asked an [PAL:2]itinerant[N] inventor[PAL:0] for help.[FIN] Why would he ask an[N] unknown inventor to help[N] with something that's[N] so important?[FIN] Makes me nervous.[N][N][N][JMP:&string_058981]`

string_058652 `[DEF] “Hello. I'm Mint.[N] It seems the children[N] have been found.[FIN] He's invented some good[N] things, but he's had[N] just as many failures.[FIN] I found out by chance.[N] Usually the police or[N] townspeople take care of[N] this, not inventors.[FIN] We must do something.[N] What a bother.[N][N][JMP:&string_058981]`

string_05871B `[DEF]“Hello. I'm Mint.[N] I have some bad news.[N] This section is closed[N] for an investigation![FIN] When the[N] investigation is over,[N] there'll be a huge scoop[N] for everyone! I promise!”[FIN][::] Everyone,[N] watch this space![N][N][JMP:&string_058981]`

string_0587D8 `[DEF]“Hello. I'm Mint.[FIN] Why exactly have so many[N] Hackers been here[N] lately? One reason[N] is clear.[FIN] The [PAL:2]Tetron[PAL:0] Stone[N] is what they want.[N] But no one knows what it[N] actually looks like.[FIN][::] Not much is known about[N] the Hackers,[FIN] but I intend[N] to continue gathering[N] information about them.[FIN][JMP:&string_05871B+M]`

string_0588CA `[DEF]“Hello. I'm Mint.[N] It's clear the new[N] secretary, Rose, is[N] one of the Hackers![FIN] The Hackers have[N] kidnapped the real Mayor[N] and replaced him with[N] a fake Mayor.[FIN] The one who saved Rococo[N] from the Hackers is[N] [NAM:0]! The Mayor[N] was saved, too.[FIN][JMP:&string_0587D8+M]`

string_058981 `[PAL:3]    Mint, Rococo Reporter[PAL:0]”[END]`