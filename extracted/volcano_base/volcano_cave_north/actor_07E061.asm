?BANK 07

?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07E061 [
  actor < #00, #00, #68, #00, #00, {

  code_07E066:
    COP [gate_flag_expr] ( #$10B0, #$80B9 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [queue_sfx_3] ( #23 )
    LDA #$0078
    STA $30
    COP [camera_y_shake]
    COP [wait_flag] ( #$0002 )
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0068, #$0040 )
    STZ $30
    COP [redraw_tile_rows] ( #70, #07, #08, #20, #03, #01 )
    COP [set_flag] ( #$836B )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07E0FF )
    COP [set_flag] ( #$8001 )
    COP [destroy_self]
    RTL 
} >
]

string_07E0AF `[DEF][TPL:4][NAM:0]![N]You're still here!?[FIN]The others from Rococo[N]have fled. It's dangerous[N]to be here. Quick, run![END]`

string_07E0FF `[DEF][TPL:4]...Wow, a narrow escape![N]If we'd waited[N]any longer....![FIN]There's something I want[N]to check out. I'm going[N]into the forest.[N]OK?[PAU:1E] Don't get lost![END]`