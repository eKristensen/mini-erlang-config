-module(server).
-behaviour(gen_server_plus).

-export([init/1]).

-export([handle_plus_call/5, handle_plus_cast/3 ]).

init(_) ->
  {ok,undefined}.

handle_plus_call({switch, Pid}, _From,start,{}, GlobalState) ->
    {reply, ok, switch, Pid, GlobalState};

handle_plus_call({router, Pid}, _From, start, {}, GlobalState) ->
    {reply, ok, router, Pid, GlobalState};

handle_plus_call({AAAServer, PortConfig}, _, switch,Pid, GlobalState) ->
    case gen_server:call(Pid, {aaa, AAAServer}) of
      ok ->
        case gen_server:call(Pid, {port_aaa, PortConfig}) of
          ok -> {reply, ok, done, undefined, GlobalState};
          _ -> {reply, error, error, undefined, GlobalState}
        end;
      _ -> {reply, error, error, undefined, GlobalState}
    end;

handle_plus_call(Configuration, _, router, Pid, GlobalState) ->
    case gen_server:call(Pid, Configuration) of
      ok -> {reply, ok, done, undefined, GlobalState};
      _ -> {reply, error, error, undefined, GlobalState}
    end;

handle_plus_call(_Msg, _From, _, SessionState, GlobalState) ->
    io:format("DEBUG: Server got unsupported message"),
    {reply, error, SessionState, GlobalState}.


handle_plus_cast(_, SessionState, GlobalState) ->
    io:format("No cast support~n"),
    {noreply, SessionState, GlobalState}.

