---------------------------------------------

actor_09BC9D [
  actor < #00, #00, #69, #80, #00, {

  code_09BCA2:
    COP [set_interact] ( &code_09BCA9 )
    COP [yield]
    RTL 
} >
]

code_09BCA9 {
    COP [branch_if_map] ( #$0088, &code_09BCCC )
    COP [branch_if_map] ( #$009D, &code_09BCD1 )
    COP [branch_if_map] ( #$0094, &code_09BCE0 )
    COP [branch_if_map] ( #$008E, &code_09BCDB )
    COP [branch_if_map] ( #$0086, &code_09BCD6 )
    COP [show_dialog] ( &string_09BD2C )
    RTL 
}

code_09BCCC {
    COP [show_dialog] ( &string_09BE3D )
    RTL 
}

code_09BCD1 {
    COP [show_dialog] ( &string_09BCE5 )
    RTL 
}

code_09BCD6 {
    COP [show_dialog] ( &string_09BDB8 )
    RTL 
}

code_09BCDB {
    COP [show_dialog] ( &string_09BD7A )
    RTL 
}

code_09BCE0 {
    COP [show_dialog] ( &string_09BDE6 )
    RTL 
}

string_09BCE5 `[DEF][PAL:3] Chief Exec.Toilet[N][N][PAL:2] Penalty for use, [N] 10 years toilet cleaning![PAL:0][END]`

string_09BD2C `[DEF][PAL:2]   Hacker Public Toilet[N][PAL:3] Chief Exec.Toilet[N][PAL:2] Do not use![N][PAU:1E] Don't forget to flush![PAL:0][END]`

string_09BD7A `[DEF] Left [PAL:2]R & D[N][PAL:0] No Unauthorized Personnel.[N][N] Quiet, please![END]`

string_09BDB8 `[DEF][PAL:2] Hacker Lunchroom[N][N] This Week - [N][PAL:3] Giblet Stew.[PAL:0][END]`

string_09BDE6 `[DEF][PAL:3]   Earthquake Device Room[N][PAL:2] Authorized Personnel[N] Only!![N]               Dr.Einst[PAL:0][END]`

string_09BE3D `[DEF] ↑ R & D[N] ← Lunchroom[N] Be careful not to lose[N] your way.[END]`