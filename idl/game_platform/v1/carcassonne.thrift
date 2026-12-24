namespace go pam.game.platform.v1
namespace js pam.game.platform.v1
include "room.thrift"
include "types.thrift"

struct CarcassonneTile {
  1: required i32 x,
  2: required i32 y,
  3: required string type,
  4: required i32 rot,
}

struct CarcassonneClaim {
  1: required i32 x,
  2: required i32 y,
  3: required string feature,
  4: required string owner,
}

struct CarcassonnePlayerState {
  1: required i32 score,
  2: required i32 supply,
  3: required map<string, i32> breakdown,
}

struct CarcassonnePlaceTilePayload {
  1: required i32 x,
  2: required i32 y,
  3: required i32 rot,
  4: required i32 turnNumber,
}

struct CarcassonnePlaceMeeplePayload {
  1: required string feature,
  2: required i32 turnNumber,
}

struct CarcassonneNextTurnPayload {
  1: required i32 turnNumber,
}

struct CarcassonneFeature {
  1: required string id,
  2: required string kind,
  3: required list<i32> ports,
  4: required list<i32> adjacent,
}

struct CarcassonnePart {
  1: required CarcassonneTile tile,
  2: required CarcassonneFeature feature,
  3: required string key,
}

struct CarcassonneRegion {
  1: required list<CarcassonnePart> parts,
  2: required list<CarcassonneTile> tiles,
  3: required i32 open,
  4: required i32 shields,
  5: required bool complete,
}

struct CarcassonneClaimOption {
  1: required CarcassonneFeature feature,
  2: required bool available,
  3: required string reason,
  4: required CarcassonneRegion region,
  5: required i32 cities,
}

struct CarcassonneAward {
  1: required string kind,
  2: required i32 points,
  3: required list<string> winners,
  4: required list<CarcassonneClaim> returned,
  5: required CarcassonneRegion region,
  6: required i32 cities,
}

struct CarcassonneAction {
  1: required i32 id,
  2: required i32 turnNumber,
  3: required string playerID,
  4: required string kind,
  5: optional CarcassonneTile tile,
  6: required string feature,
  7: required bool automatic,
}

struct CarcassonneResult {
  1: required list<string> winnerIDs,
  2: required map<string, i32> scores,
  3: required map<string, i32> ranks,
  4: required i32 turns,
  5: required string reason,
}

struct CarcassonneRoomData {
  1: required string gameStatus,
  2: required string currentPlayer,
  3: required i32 turnNumber,
  4: required list<CarcassonneTile> board,
  5: required list<CarcassonneClaim> claims,
  6: required string currentTile,
  7: optional CarcassonneTile lastTile,
  8: required i32 deckCount,
  9: required i32 drawCount,
  10: required i32 discardCount,
  11: required list<CarcassonnePlaceTilePayload> legalMoves,
  12: required list<CarcassonneClaimOption> claimOptions,
  13: required list<CarcassonneAward> awards,
  14: required list<CarcassonneAction> activityLog,
  15: optional string turnDeadline,
  16: optional i64 turnTimeoutMs,
  17: optional string transitionDeadline,
  18: required map<string, room.RoomPlayer> players,
  19: required list<string> playerOrder,
}

struct CarcassonneRoomView {
  1: required string playerId,
  2: required string ownerID,
  3: required string visibility,
  4: required map<string, CarcassonnePlayerState> playerData,
  5: required CarcassonneRoomData roomData,
  6: optional CarcassonneResult result,
}

struct CarcassonneReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: optional types.ReplayEvent currentEvent,
  4: required CarcassonneRoomData roomData,
  5: required map<string, CarcassonnePlayerState> playersData,
  6: optional CarcassonneResult result,
}

union CarcassonneCommandPayload {
  1: CarcassonnePlaceTilePayload placeTile,
  2: CarcassonnePlaceMeeplePayload placeMeeple,
  3: CarcassonneNextTurnPayload nextTurn,
}
