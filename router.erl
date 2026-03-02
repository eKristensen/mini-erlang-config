-module(router).
-behaviour(gen_server).

% Updated: Simplified even more, let us just make this one accept anything.

% In this example we pretent there exists two templates that can be applied to any port
% "internet" and "lan", for the inside and outside of a network.
% This is an extremely simple model of a router

% This example is very similar to the switch example, but without the AAA requirement
% The core idea is to represent a flat configuration that can be done in one step, i.e. one request reply.
% Both this example and the switch example could be for a switch, calling this one a router is to distinguish
% the two examples to a much higher degree than it is about making this seem like a real device.

-export([init/1]).

-export([handle_call/3, handle_cast/2]).

% What makes this interesting?
% Port configuration depends on AAA definition in a prior call
% Port config can fail if port does not exist. Not all devices have the same ports. Only the device knows.

init(_) ->
  {ok,{[],undefined}}.

% Accept any configuraiton.
handle_call(NewConfiguration,_,_) ->
  {reply,ok,NewConfiguration}.

% Ignore cast
handle_cast(_,S) -> {noreply,S}.

