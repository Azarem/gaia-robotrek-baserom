?INCLUDE 'chunk_048000'

---------------------------------------------

actor_09A84F [
  actor < #00, #00, #49, #00, #00, {

  code_09A854:
    COP [gate_flag_expr] ( #$10AA, #$80AB )
    COP [solid_on]
    COP [set_interact] ( &code_09A8EF )

  code_09A860:
    COP [wait_facing] ( &code_09A860 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09A860

  code_09A86B:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #10, #32, #19, #02 )
    COP [queue_sfx_3] ( #0C )
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [delay_frames] ( #$0010 )
    COP [companion_sprite_set] ( #00 )
    COP [set_anim_spd] ( #00, #3C )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_09A983 )
    COP [solid_off]
    COP [solid_off]
    STZ $30

  loc_09A899:
    COP [walk_seeks] ( #00, #03, #04, #01 )
    COP [wait_anim_done]
    BRA loc_09A899

  loc_09A8A3:
    COP [walk_to_y] ( #04, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09A8A3

  loc_09A8B0:
    COP [walk_to_x] ( #07, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09A8B0

  loc_09A8BD:
    COP [walk_to_y] ( #04, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09A8BD

  loc_09A8CA:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09A8CA

  loc_09A8D7:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09A8D7

  loc_09A8E4:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$80AB )
    COP [destroy_self]
    RTL 
} >
]

code_09A8EF {
    COP [branch_if_at_xy_facing] ( #1A, #03, #FF, &code_09A909 )
    COP [show_dialog] ( &string_09A90E )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_09A86B )
    RTL 
}

code_09A909 {
    COP [show_dialog] ( &string_09A94C )
    RTL 
}

string_09A90E `[DEF][TPL:3]Ah, you've come. We'll[N]use this Machine to make[N]you human again. [PAU:14]OK?[END]`

string_09A94C `[DEF][TPL:3]Hey, little mouse.[N]Don't be shy.[N]Come here.[END]`

string_09A96C `[DEF] [NAM:0][N] became human again![END]`

string_09A983 `[DEF][TPL:3][DLY:9]...Hmmm... Are you[N][DLY:0][NAM:0]?[N]You look a little green.[FIN]Why did you come back?[N][PAU:1E]What?[PAU:1E][N]To stop the earthquake?[FIN]Idiot. The [PAL:2]Quake Machine[PAL:0][N]can be stopped.[FIN]The Director and the[N][PAL:2]Head Soldier[PAL:0] know how.[FIN][PAL:2]Head soldiers are turned[N]to mice[PAL:0]...[N]Don't tell anyone.[FIN]I'm going now. If that[N]tomboy comes back, don't[N]let her bug you.[FIN][N]Well, don't make[N]a mess of it![END]`