Frogger

This is a frogger game created by Hammy2015 in the Godot game engine (4.5).

The game is mostly playable at the time I am calling the end of the project (2-26-26), I may return to this at some later point, here are a couple things I would like to add:
  - Death animations
  - Music
  - Sound effects
  - Main menu graphics
  - Options menu

Outstanding bugs:
  - Detection for when on logs on water tiles is a little buggy
    - I have a "fix" in place which is basically just delaying the death by 10 frames because it seemed to be a 1-2 frame bug where frogger would think it was in the water even though it was on a log
  - Highscores will record twice
    - I believe this is an issue with the game calling the game_over() function multiple times when dying but haven't fully debugged it
