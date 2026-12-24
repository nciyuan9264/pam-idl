namespace go pam.game.platform.v1
namespace js pam.game.platform.v1
include "room.thrift"
include "types.thrift"
struct TicketToRideTicket { 1: required string id, 2: required string a, 3: required string b, 4: required i32 points, 5: required bool complete, }
struct TicketToRidePublicPlayer { 1: required i32 score, 2: required i32 handCount, 3: required i32 ticketCount, 4: required i32 trains, }
struct TicketToRidePrivatePlayer { 1: required list<i32> hand, 2: required list<TicketToRideTicket> tickets, 3: required list<TicketToRideTicket> pendingTickets, 4: required i32 minKeep, 5: required list<string> legalRoutes, 6: required bool canPass, }
struct TicketToRideScore { 1: required i32 routes, 2: required i32 completed, 3: required i32 failed, 4: required i32 completedCount, 5: required i32 longest, 6: required i32 bonus, 7: required i32 total, }
struct TicketToRideResult { 1: required list<string> winnerIDs, 2: required map<string,i32> scores, 3: required map<string,i32> ranks, 4: required map<string,TicketToRideScore> breakdown, 5: required map<string,list<TicketToRideTicket>> tickets, 6: required string reason, }
struct TicketToRideAction { 1: required i32 id, 2: required i32 turnNumber, 3: required string playerID, 4: required string kind, 5: required string routeID, 6: required string message, }
struct TicketToRideRoomData { 1: required string gameStatus, 2: required string currentPlayer, 3: required i32 turnNumber, 4: required i32 phaseVersion, 5: required map<string,string> claims, 6: required list<i32> market, 7: required i32 deckCount, 8: required i32 discardCount, 9: required i32 ticketDeckCount, 10: required i32 draws, 11: required i32 finalRemaining, 12: required string finalPlayer, 13: required list<TicketToRideAction> activityLog, 14: required map<string,room.RoomPlayer> players, 15: required list<string> playerOrder, 16: optional string turnDeadline, 17: optional i64 turnTimeoutMs, }
struct TicketToRideRoomView { 1: required string playerId, 2: required string ownerID, 3: required string visibility, 4: required TicketToRideRoomData roomData, 5: required map<string,TicketToRidePublicPlayer> playerData, 6: optional TicketToRidePrivatePlayer self, 7: optional TicketToRideResult result, }
struct TicketToRideReplaySnapshot { 1: required i32 seq, 2: required i32 totalEvents, 3: optional types.ReplayEvent currentEvent, 4: required TicketToRideRoomData roomData, 5: required map<string,TicketToRidePublicPlayer> playersData, 6: optional TicketToRideResult result, }
// Each action carries a turn and phase fence; a face-up draw also carries its color.
struct TicketToRideActionPayload { 1: required i32 turnNumber, 2: required i32 phaseVersion, 3: optional i32 index, 4: optional string color, 5: optional string routeID, 6: optional i32 wild, 7: optional list<string> ticketIDs, }
union TicketToRideCommandPayload { 1: TicketToRideActionPayload drawTrain, 2: TicketToRideActionPayload claimRoute, 3: TicketToRideActionPayload drawTickets, 4: TicketToRideActionPayload keepTickets, 5: TicketToRideActionPayload pass, }
