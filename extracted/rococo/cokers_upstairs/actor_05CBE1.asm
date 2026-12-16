---------------------------------------------

actor_05CBE1 [
  actor < #00, #00, #69, #80, #00, {

  code_05CBE6:
    COP [set_interact] ( &code_05CBED )

  loc_05CBEA:
    COP [yield]
    RTL 
} >
]

code_05CBED {
    COP [queue_player_script] ( #06, &code_05CBF3 )
    RTL 
}

code_05CBF3 {
    COP [switch_counter] ( #01, #01, &code_05CBFF )
    COP [show_dialog] ( &string_05CC21 )
    BRA loc_05CBEA
}

code_05CBFF {
    COP [show_dialog] ( &string_05CC66 )
    COP [branch_if_flag] ( #$8188, &code_05CC1B )
    COP [branch_if_flag] ( #$8070, &code_05CC15 )
    COP [show_dialog] ( &string_05CC9C )
    BRA loc_05CBEA
}

code_05CC15 {
    COP [show_dialog] ( &string_05CD35 )
    BRA loc_05CBEA
}

code_05CC1B {
    COP [show_dialog] ( &string_05CDBB )
    BRA loc_05CBEA
}

string_05CC21 `[DEF] [NAM:0] has found[N] the [PAL:2]Old Album[PAL:0].[N] The old woman was pretty[N] when she was young.[END]`

string_05CC66 `[DEF] [NAM:0] has the [PAL:2]Diary[N][PAL:0] in his hand! It's[N] a young man's diary.[NXT]`

string_05CC9C `[DEF][PAL:2] * Month, * Day[N] I went to her house[N] again today. Again her[N] father turned me away...[FIN] They say our families[N] are not on speaking[N] terms.[FIN] What has that got to do[N] with the two of us?[PAL:0][END]`

string_05CD35 `[DEF][PAL:2] * Month, * Day[N] She and I left town.[N] There is no other way[N] for us to be together.[FIN] My only concern is for[N] the mother[N] I left behind.[N] I'm sorry, Mother.[PAL:0][END]`

string_05CDBB `[DEF][PAL:2] * Month, * Day[N] I have begun[N] preparations for our[N] wedding day.[FIN] I look forward to it.[N] We must thank the Deity[N] for making it possible[N] for us to meet.[PAL:0][END]`