-module(switch).
-behaviour(gen_server).

-export([init/1]).

-export([handle_call/3, handle_cast/2]).

% What makes this interesting?
% Port configuration depends on AAA definition in a prior call
% Port config can fail if port does not exist. Not all devices have the same ports. Only the device knows.

% The emulated switch is a bit special as the only config you can add is aaa on a port
% for a predefined aaa server. This is to emulate dependency in a flat configuration file
% like in real life. However take note that this is an extreme simplification.


init(Ports) ->
  % init state: Empty AAA list, and init ports
  PortConfig = maps:from_keys(Ports, undefined),
  {ok,{[],PortConfig}}.

% Call 1: Add AAA server
handle_call({aaa, String},_,{AAA,Ports}) ->
  % Accept any just add to list
  {reply,ok,{[String|AAA],Ports}};

% Call2: Assign AAA server to port
handle_call({port_aaa,{Port,AAAServer}},_,{AAA,Ports}) ->
  case lists:member(AAAServer, AAA) of
    true -> add_valid_aaa_to_port(Port, AAAServer, {AAA,Ports});
    false -> {reply,aaa_does_not_exist,{AAA,Ports}}
  end.

% Ignore cast
handle_cast(_,S) -> {noreply,S}.

add_valid_aaa_to_port(Port, AAAServer, {AAA,Ports}) ->
  case maps:find(Port, Ports) of
    {ok, _} ->
      % Note: In this simple version we just override the port config. No merge.
      NewPorts = Ports#{Port => AAAServer},
      {reply, ok, {AAA,NewPorts}};
    _ ->
      {reply, port_does_not_exist,{AAA,Ports}}
    end.

