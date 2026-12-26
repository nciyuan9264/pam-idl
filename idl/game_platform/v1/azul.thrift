namespace go pam.game.platform.v1
namespace js pam.game.platform.v1

include "room.thrift"
include "types.thrift"

// Colors: 0 blue, 1 yellow, 2 red, 3 black, 4 white. Floor marker: 5.
// Empty pattern lines use color -1. Source -1 is the center; row -1 is floor.
struct AzulPatternLine {
  1: required i32 color,
  2: required i32 count,
}

struct AzulPlayerState {
  1: required i32 score,
  2: required list<AzulPatternLine> lines,
  3: required list<list<bool>> wall,
  4: required list<i32> floor,
}

struct AzulTakeTilesPayload {
  1: required i32 source,
  2: required i32 color,
  3: required i32 row,
}

struct AzulMoveOption {
  1: required i32 source,
  2: required i32 color,
  3: required i32 row,
  4: required i32 count,
  5: required i32 placed,
  6: required i32 overflow,
  7: required bool first,
  8: required i32 penalty,
  9: required i32 points,
  10: required bool complete,
  11: required i32 horizontal,
  12: required i32 vertical,
}

struct AzulWallMove {
  1: required i32 row,
  2: required i32 col,
  3: required i32 color,
  4: required i32 points,
  5: required i32 horizontal,
  6: required i32 vertical,
}

struct AzulBonus {
  1: required i32 rows,
  2: required i32 columns,
  3: required i32 colors,
  4: required i32 total,
}

struct AzulRoundResult {
  1: required i32 before,
  2: required i32 gain,
  3: required i32 penalty,
  4: required i32 after,
  5: required list<AzulWallMove> moves,
  6: required AzulBonus bonus,
}

struct AzulAction {
  1: required i32 id,
  2: required i32 round,
  3: required string playerID,
  4: required string kind,
  5: required i32 source,
  6: required i32 color,
  7: required i32 row,
  8: required i32 count,
  9: required i32 placed,
  10: required i32 overflow,
  11: required bool first,
  12: required bool automatic,
}

struct AzulResult {
  1: required list<string> winnerIDs,
  2: required map<string, i32> scores,
  3: required map<string, i32> ranks,
  4: required i32 rounds,
  5: required string reason,
}

struct AzulRoomData {
  1: required string gameStatus,
  2: required string currentPlayer,
  3: required string nextStarter,
  4: required i32 round,
  5: required i32 turnNumber,
  6: required list<list<i32>> factories,
  7: required list<i32> center,
  8: required bool firstAvailable,
  9: required i32 bagCount,
  10: required list<AzulMoveOption> legalMoves,
  11: required map<string, AzulRoundResult> roundResults,
  12: required list<AzulAction> activityLog,
  13: optional AzulAction lastAction,
  14: optional string turnDeadline,
  15: optional i64 turnTimeoutMs,
  16: optional string transitionDeadline,
  17: required map<string, room.RoomPlayer> players,
  18: required list<string> playerOrder,
  // Live drafting only: predicted settlement if the round ended at this board.
  // Committed scores stay in roundResults; older servers may omit this field.
  19: optional map<string, AzulRoundResult> roundPreview,
}

struct AzulRoomView {
  1: required string playerId,
  2: required string ownerID,
  3: required string visibility,
  4: required map<string, AzulPlayerState> playerData,
  5: required AzulRoomData roomData,
  6: optional AzulResult result,
}

struct AzulReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: optional types.ReplayEvent currentEvent,
  4: required AzulRoomData roomData,
  5: required map<string, AzulPlayerState> playersData,
  6: optional AzulResult result,
}

union AzulCommandPayload {
  1: AzulTakeTilesPayload takeTiles,
  2: types.EmptyPayload nextRound,
}
