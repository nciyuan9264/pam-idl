namespace go pam.game.platform.v1
namespace js pam.game.platform.v1

include "room.thrift"
include "types.thrift"

struct YahtzeeScore {
  1: required i32 upper,
  2: required i32 upperBonus,
  3: required i32 lower,
  4: required i32 yahtzeeBonus,
  5: required i32 total,
  6: required i32 filled,
}
struct YahtzeePlayerState {
  1: required map<string, i32> scores,
  2: required YahtzeeScore summary,
}
struct YahtzeeScoreOption {
  1: required string category,
  2: required i32 score,
  3: required i32 yahtzeeBonus,
  4: required i32 upperBonus,
}
struct YahtzeeAction {
  1: required i32 id,
  2: required i32 turnNumber,
  3: required string playerID,
  4: required string kind,
  5: required list<i32> dice,
  6: required list<bool> held,
  7: required i32 rollCount,
  8: optional string category,
  9: required i32 score,
  10: required i32 yahtzeeBonus,
  11: required i32 upperBonus,
  12: required bool automatic,
}
struct YahtzeeRoomData {
  1: required string gameStatus,
  2: required string currentPlayer,
  3: required i32 turnNumber,
  4: required i32 phaseVersion,
  5: required list<i32> dice,
  6: required list<bool> held,
  7: required i32 rollCount,
  8: required list<YahtzeeScoreOption> scoreOptions,
  9: required list<YahtzeeAction> activityLog,
  10: optional string turnDeadline,
  11: required i64 turnTimeoutMs,
  12: required map<string, room.RoomPlayer> players,
  13: required list<string> playerOrder,
}
struct YahtzeeResult {
  1: required list<string> winnerIDs,
  2: required map<string, i32> ranks,
  3: required map<string, YahtzeeScore> breakdown,
  4: required string reason,
}
struct YahtzeeRoomView {
  1: required string playerId,
  2: required string ownerID,
  3: required string visibility,
  4: required map<string, YahtzeePlayerState> playerData,
  5: required YahtzeeRoomData roomData,
  6: optional YahtzeeResult result,
}
struct YahtzeeReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: optional types.ReplayEvent currentEvent,
  4: required YahtzeeRoomData roomData,
  5: required map<string, YahtzeePlayerState> playersData,
  6: optional YahtzeeResult result,
}
struct YahtzeeActionPayload {
  1: required i32 turnNumber,
  2: required i32 phaseVersion,
  3: optional i32 index,
  4: optional string category,
}
union YahtzeeCommandPayload {
  1: YahtzeeActionPayload rollDice,
  2: YahtzeeActionPayload holdDie,
  3: YahtzeeActionPayload score,
}
