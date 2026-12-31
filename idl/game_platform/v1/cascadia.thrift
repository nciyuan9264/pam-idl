namespace go pam.game.platform.v1
namespace js pam.game.platform.v1
include "room.thrift"
include "types.thrift"

struct CascadiaPoint { 1: required i32 q, 2: required i32 r }
struct CascadiaTile {
  1: required string id,
  2: required list<string> habitats,
  3: required list<string> wildlife,
  4: required i32 rotation,
}
struct CascadiaCell {
  1: required string id,
  2: required list<string> habitats,
  3: required list<string> wildlife,
  4: required i32 rotation,
  5: required i32 q,
  6: required i32 r,
  7: optional string animal,
}
struct CascadiaScore {
  1: required map<string, i32> animals,
  2: required map<string, i32> habitats,
  3: required map<string, i32> bonuses,
  4: required i32 nature,
  5: required i32 total,
}
struct CascadiaPlayerState {
  1: required list<CascadiaCell> board,
  2: required i32 nature,
  3: required i32 turns,
  4: required CascadiaScore score,
}
struct CascadiaSetup { 1: required map<string, string> cards }
struct CascadiaCommitPayload {
  1: required i32 turnNumber,
  2: required i32 tileIndex,
  3: required i32 animalIndex,
  4: required i32 q,
  5: required i32 r,
  6: required i32 rotation,
  7: optional i32 animalQ,
  8: optional i32 animalR,
  9: required bool discardAnimal,
  10: required bool useNature,
}
struct CascadiaRefreshPayload {
  1: required i32 turnNumber,
  2: required list<i32> indices,
  3: required bool useNature,
}
struct CascadiaAction {
  1: required i32 id,
  2: required i32 turnNumber,
  3: required string playerID,
  4: required string kind,
  5: optional CascadiaCommitPayload move,
  6: optional CascadiaCell cell,
  7: optional string animal,
  8: required i32 natureGain,
  9: required bool automatic,
}
struct CascadiaResult {
  1: required list<string> winnerIDs,
  2: required map<string, i32> scores,
  3: required map<string, i32> ranks,
  4: required string reason,
}
struct CascadiaRoomData {
  1: required string gameStatus,
  2: required string currentPlayer,
  3: required i32 turnNumber,
  4: required i32 completedTurns,
  5: required i32 totalTurns,
  6: required map<string, string> cards,
  7: required list<CascadiaTile> marketTiles,
  8: required list<string> marketAnimals,
  9: required list<CascadiaPoint> legalPlacements,
  10: required list<i32> overpopulation,
  11: required bool freeRefreshUsed,
  12: required list<CascadiaAction> activityLog,
  13: optional string turnDeadline,
  14: required i64 turnTimeoutMs,
  15: required map<string, room.RoomPlayer> players,
  16: required list<string> playerOrder,
}
struct CascadiaRoomView {
  1: required string playerId,
  2: required string ownerID,
  3: required string visibility,
  4: required map<string, CascadiaPlayerState> playerData,
  5: required CascadiaRoomData roomData,
  6: optional CascadiaResult result,
}
struct CascadiaReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: optional types.ReplayEvent currentEvent,
  4: required CascadiaRoomData roomData,
  5: required map<string, CascadiaPlayerState> playersData,
  6: optional CascadiaResult result,
}
union CascadiaCommandPayload {
  1: CascadiaCommitPayload commitTurn,
  2: CascadiaRefreshPayload refreshWildlife,
  3: CascadiaSetup configure,
}
