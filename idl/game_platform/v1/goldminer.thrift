namespace go pam.game.platform.v1
namespace js pam.game.platform.v1
include "room.thrift"
include "types.thrift"
struct GoldMinerRules {
 1: required i32 roundSeconds,
 2: required i32 shopSeconds,
 3: required list<i32> targets,
 4: required list<i32> cooperativeTargets,
 5: optional bool cooperativeSharedWallet,
 6: optional bool instantHooks,
}
struct GoldMinerSetup { 1: required string mode, 2: required GoldMinerRules rules }
struct GoldMinerHook {
 1: required string phase,
 2: required double angle,
 3: required double length,
 4: required double speed,
 5: required i32 itemID,
 6: required i64 idleAt,
}
struct GoldMinerPlayer {
 1: required i32 money,
 2: required i32 earned,
 3: required i32 roundEarned,
 4: required bool eliminated,
 5: required i32 eliminatedRound,
 6: required i32 dynamite,
 7: required map<string,bool> buffs,
 8: required map<string,bool> nextBuffs,
 9: required bool shopReady,
 10: required GoldMinerHook hook,
 11: required double x,
 12: required double y,
}
struct GoldMinerMineral {
 1: required i32 id,
 2: required string kind,
 3: required double x,
 4: required double y,
 5: required double baseX,
 6: required double radius,
 7: required i32 value,
 8: required double speed,
 9: required string owner,
 10: required bool removed,
}
struct GoldMinerEvent { 1: required i32 id, 2: required i32 round, 3: required i64 at, 4: required string playerID, 5: required string kind, 6: required i32 value }
struct GoldMinerRoundResult {
 1: required i32 round,
 2: required i32 target,
 3: required i32 teamMoney,
 4: required bool passed,
 5: required map<string,i32> money,
 6: required map<string,i32> earned,
 7: required list<string> eliminated,
}
struct GoldMinerShopItem { 1: required string id, 2: required string name, 3: required i32 price, 4: required string description }
struct GoldMinerRoomData {
 1: required string gameStatus,
 2: required string mode,
 3: required i32 round,
 4: required i32 totalRounds,
 5: required string roundName,
 6: required i32 target,
 7: required string serverTime,
 8: required string roundStart,
 9: optional string turnDeadline,
 10: required i64 turnTimeoutMs,
 11: required i32 turnNumber,
 12: required i32 phaseVersion,
 13: required map<string,room.RoomPlayer> players,
 14: required list<string> playerOrder,
 15: required map<string,GoldMinerPlayer> miners,
 16: required list<GoldMinerMineral> minerals,
 17: required list<GoldMinerEvent> activityLog,
 18: required list<GoldMinerRoundResult> roundResults,
 19: required list<GoldMinerShopItem> shop,
 20: required GoldMinerRules rules,
}
struct GoldMinerResult { 1: required list<string> winnerIDs, 2: required map<string,i32> ranks, 3: required map<string,i32> money, 4: required string reason }
struct GoldMinerRoomView { 1: required string playerId, 2: required string ownerID, 3: required string visibility, 4: required GoldMinerRoomData roomData, 5: optional GoldMinerResult result }
struct GoldMinerActionPayload { 1: required i32 round, 2: optional string item, 3: optional double angle, 4: optional i64 aimAt }
union GoldMinerCommandPayload {
 1: GoldMinerSetup configure,
 2: GoldMinerActionPayload drop,
 3: GoldMinerActionPayload dynamite,
 4: GoldMinerActionPayload buy,
 5: GoldMinerActionPayload shopReady,
}
struct GoldMinerReplaySnapshot { 1: required i32 seq, 2: required i32 totalEvents, 3: optional types.ReplayEvent currentEvent, 4: required GoldMinerRoomData roomData, 5: optional GoldMinerResult result }
