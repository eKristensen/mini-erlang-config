#!/usr/bin/env escript
%%! -noshell -pa .

main(_Args) ->
    ok = compile_and_load(server),
    ok = compile_and_load(switch),
    ok = compile_and_load(client),
    ok = compile_and_load(gen_server_plus),

    {ok, ServerPid} = gen_server_plus:start_link(server, [], []),

    %NewRes = gen_server_plus:new(ServerPid),
    %io:format("new/1 => ~p~n", [NewRes]),

    {ok, SwitchPid} = gen_server:start(switch, ["Port1","Port2"], []),

    ConfRes = client:configure_switch(ServerPid, SwitchPid),
    io:format("configure_switch => ~p~n", [ConfRes]),

    {ok, RouterPid} = gen_server:start(router, [], []),
    ConfRes2 = client:configure_router(ServerPid, RouterPid),
    io:format("configure_router => ~p~n", [ConfRes2]),

    ok.

compile_and_load(Mod) ->
    File = atom_to_list(Mod) ++ ".erl",
    case compile:file(File, [report_errors, report_warnings, binary]) of
        {ok, Mod, Bin} ->
            case code:load_binary(Mod, File, Bin) of
                {module, Mod} -> ok;
                Error -> exit({load_failed, Mod, Error})
            end;
        Error ->
            exit({compile_failed, Mod, Error})
    end.
