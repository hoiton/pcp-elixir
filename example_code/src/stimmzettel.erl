-module(stimmzettel).
-export([abgeben/2]).

abgeben(Pid, Sprache) ->
    Pid ! {stimme, Sprache}.
