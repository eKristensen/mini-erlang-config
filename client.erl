-module(client).

-export([configure_switch/2, configure_router/2 ]).

configure_switch(ServerPid, SwitchPid) ->
  % Start switch session
  {new_fresh_session, SessionID} = gen_server_plus:new(ServerPid),
  % Chose switch
  _ = gen_server_plus:call(ServerPid, SessionID, {switch, SwitchPid}),
  % Send configuration
  _ = gen_server_plus:call(ServerPid, SessionID, {"Test", {"Port1","Test"}}),
  % End? 
  gen_server_plus:close(ServerPid,SessionID).


configure_router(ServerPid, RouterPid) ->
  % Start switch session
  {new_fresh_session, SessionID} = gen_server_plus:new(ServerPid),
  % Chose switch
  _ = gen_server_plus:call(ServerPid, SessionID, {router, RouterPid}),
  % Send configuration
  _ = gen_server_plus:call(ServerPid, SessionID, {"Test", {"Port1","Test"}}),
  % End? 
  gen_server_plus:close(ServerPid,SessionID).
