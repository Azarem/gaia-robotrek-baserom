?BANK 0C

---------------------------------------------

actor_0CB23A [
  actor < #00, #00, #49, #00, #00, {

  code_0CB23F:
    COP [gate_flag] ( #$8141 )

  loc_0CB243:
    COP [branch_if_flag] ( #$8141, &code_0CB25D )
    COP [branch_if_flag] ( #$8001, &code_0CB256 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0CB243
} >
]

code_0CB256 {
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    BRA loc_0CB243
}

code_0CB25D {
    COP [walk_to_x] ( #1B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CB25D

  loc_0CB26A:
    COP [walk_to_y] ( #18, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB26A

  loc_0CB277:
    COP [destroy_self]
    RTL 
}

string_0CB27A `[DEF][PAL:2]Soldier A:[N][PAL:0]Did you hear?[N]The Ruler brought the[N]Princess of Choco here.[FIN][PAL:2]Soldier B:[N][PAL:0]Choco couldn't [N]stop the Hackers.[FIN]The Ruler [PAL:2]rules! [PAL:0]Hah hah![N][PAU:1E]Get it?[NXT]`

string_0CB313 `[PAU:3C]`

string_0CB315 `[DEF]...Ah[PAU:3C]...Well...[N][PAU:3C]...Where will the[N]next attack be?[NXT]`

string_0CB345 `[DEF][PAL:2]Soldier C:[N][PAL:0]Probably [N][PAL:2]Quintenix[PAL:0] next.[N]I hear it will be soon.[FIN][PAL:2]Soldier B:[N][PAL:0]Too bad. A little planet[N]like that can't compete[N]with the Fortress.[END]`

string_0CB3C7 `[DEF][PAL:3]Hacker Soldiers![N]Intruder in the Fortress![N]All personnel![N]Red alert![PAL:0][END]`