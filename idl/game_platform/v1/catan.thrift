namespace go pam.game.platform.v1
namespace js pam.game.platform.v1

include "room.thrift"
include "types.thrift"

// Resources: 0 wood, 1 brick, 2 wool, 3 grain, 4 ore. Desert is -1.
// Cards: 0 knight, 1 roads, 2 plenty, 3 monopoly, 4 victory point.
struct CatanTile {
  1: required i32 id,
  2: required i32 q,
  3: required i32 r,
  4: required i32 resource,
  5: required i32 number,
  6: required list<i32> vertices,
}
struct CatanVertex {
  1: required i32 id,
  2: required i32 x,
  3: required i32 y,
  4: required list<i32> hexes,
  5: required list<i32> edges,
  6: required string owner,
  7: required i32 level,
}
struct CatanEdge {
  1: required i32 id,
  2: required i32 a,
  3: required i32 b,
  4: required string owner,
}
struct CatanPort {
  1: required i32 a,
  2: required i32 b,
  3: required i32 resource,
  4: required i32 ratio,
}
struct CatanBoard {
  1: required list<CatanTile> tiles,
  2: required list<CatanVertex> vertices,
  3: required list<CatanEdge> edges,
  4: required list<CatanPort> ports,
}
struct CatanScore {
  1: required i32 buildings,
  2: required i32 longestRoad,
  3: required i32 largestArmy,
  4: required i32 victoryPoints,
  5: required i32 total,
}
struct CatanPublicPlayer {
  1: required i32 score,
  2: required i32 resourceCount,
  3: required i32 developmentCount,
  4: required i32 knights,
  5: required i32 roads,
  6: required i32 settlements,
  7: required i32 cities,
}
struct CatanPrivatePlayer {
  1: required list<i32> resources,
  2: required list<i32> development,
  3: required list<i32> newDevelopment,
  4: required bool usedDevelopment,
  5: required CatanScore score,
}
struct CatanOffer {
  1: required i32 id,
  2: required string playerID,
  3: required list<i32> give,
  4: required list<i32> want,
  5: required map<string, bool> responses,
}
struct CatanBuildOption {
  1: required string kind,
  2: required i32 target,
  3: required list<i32> cost,
}
struct CatanAction {
  1: required i32 id,
  2: required i32 turnNumber,
  3: required string playerID,
  4: required string kind,
  5: required i32 target,
  6: required string message,
}
struct CatanResult {
  1: required list<string> winnerIDs,
  2: required map<string, i32> scores,
  3: required map<string, i32> ranks,
  4: required map<string, CatanScore> breakdown,
  5: required i32 rounds,
  6: required string reason,
}
struct CatanRoomData {
  1: required string gameStatus,
  2: required string currentPlayer,
  3: required i32 round,
  4: required i32 turnNumber,
  5: required i32 phaseVersion,
  6: required CatanBoard board,
  7: required list<i32> bank,
  8: required i32 deckCount,
  9: required list<i32> dice,
  10: required i32 robber,
  11: required list<CatanBuildOption> legalBuilds,
  12: required list<string> victims,
  13: required map<string, i32> discards,
  14: required i32 freeRoads,
  15: required string longestRoadOwner,
  16: required string largestArmyOwner,
  17: optional CatanOffer offer,
  18: required list<CatanAction> activityLog,
  19: optional string turnDeadline,
  20: optional i64 turnTimeoutMs,
  21: required map<string, room.RoomPlayer> players,
  22: required list<string> playerOrder,
  23: required list<i32> portRatios,
}
struct CatanRoomView {
  1: required string playerId,
  2: required string ownerID,
  3: required string visibility,
  4: required map<string, CatanPublicPlayer> playerData,
  5: required CatanRoomData roomData,
  6: optional CatanPrivatePlayer self,
  7: optional CatanResult result,
}
struct CatanReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: optional types.ReplayEvent currentEvent,
  4: required CatanRoomData roomData,
  5: required map<string, CatanPublicPlayer> playersData,
  6: optional CatanResult result,
}
// Every action fences the turn and its phase; variant-specific fields are
// checked by the authoritative engine before any state is committed.
struct CatanActionPayload {
  1: required i32 turnNumber,
  2: required i32 phaseVersion,
  3: optional string building,
  4: optional i32 target,
  5: optional list<i32> resources,
  6: optional list<i32> give,
  7: optional list<i32> want,
  8: optional i32 offerID,
  9: optional string playerID,
  10: optional bool accept,
  11: optional i32 card,
}
union CatanCommandPayload {
  1: CatanActionPayload rollDice,
  2: CatanActionPayload build,
  3: CatanActionPayload buyDevelopment,
  4: CatanActionPayload bankTrade,
  5: CatanActionPayload offerTrade,
  6: CatanActionPayload respondTrade,
  7: CatanActionPayload confirmTrade,
  8: CatanActionPayload cancelTrade,
  9: CatanActionPayload discard,
  10: CatanActionPayload moveRobber,
  11: CatanActionPayload steal,
  12: CatanActionPayload playDevelopment,
  13: CatanActionPayload endTurn,
}
