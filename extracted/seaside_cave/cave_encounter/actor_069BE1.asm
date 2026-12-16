---------------------------------------------

actor_069BE1 [
  actor < #00, #00, #49, #00, #00, {

  code_069BE6:
    COP [gate_flag] ( #$802A )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_069C38 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_069CC1 )
    COP [set_flag] ( #$8002 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #08, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #09, #3C )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_069CE6 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #06, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$802A )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

string_069C38 `[DFT][PAL:2]Meta Crab:[N][PAL:0]You haven't found her[N]yet? You're wasting a lot[N]of time on one child!?[FIN]If Blackmore finds out[N]how incompetent you are[N]it will be all over[N][PAU:3C]for you![END]`

string_069CC1 `[DFT]Take the kid away[N]and look for the [TPL:0].[N][PAU:1E]Get on it![END]`

string_069CE6 `[DFT]Well... I'm going to[N]take a shower.[END]`