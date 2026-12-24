namespace go pam.game.platform.v1
namespace js pam.game.platform.v1

include "room.thrift"
include "types.thrift"

struct SevenWondersBreakdown {
  1: required i32 buildings,
  2: required i32 blue,
  3: required i32 wonders,
  4: required i32 guilds,
  5: required i32 progress,
  6: required i32 military,
  7: required i32 coins,
  8: required i32 total,
}

struct SevenWondersPlayerState {
  1: required i32 coins,
  2: required list<string> cards,
  3: required list<string> wonders,
  4: required list<string> built,
  5: required list<string> tokens,
  6: required list<i32> production,
  7: required list<string> science,
  8: required i32 score,
  9: required SevenWondersBreakdown breakdown,
}

struct SevenWondersSlot {
  1: required i32 index,
  2: required i32 row,
  3: required i32 x,
  4: required string cardID,
  5: required bool faceUp,
  6: required bool removed,
  7: required list<i32> covers,
}

struct SevenWondersQuote {
  1: required i32 total,
  2: required i32 fixed,
  3: required i32 trade,
  4: required bool chain,
  5: required list<i32> missing,
  6: required list<i32> prices,
}

struct SevenWondersDecision {
  1: required i32 turnNumber,
  2: optional string cardID,
  3: optional string wonderID,
  4: optional string tokenID,
  5: optional string playerID,
  6: optional string mode,
}

struct SevenWondersMove {
  1: required i32 turnNumber,
  2: required string cardID,
  3: optional string wonderID,
  4: required string mode,
  5: required SevenWondersQuote quote,
  6: required bool affordable,
  7: required i32 gain,
}

struct SevenWondersAction {
  1: required i32 id,
  2: required i32 age,
  3: required string playerID,
  4: required string kind,
  5: required string cardID,
  6: required string wonderID,
  7: required string tokenID,
  8: required i32 paid,
  9: required i32 gain,
}

struct SevenWondersResult {
  1: required list<string> winnerIDs,
  2: required map<string,i32> scores,
  3: required map<string,i32> ranks,
  4: required string reason,
  5: required i32 age,
}

struct SevenWondersRoomData {
  1: required string gameStatus,
  2: required i32 age,
  3: required i32 turnNumber,
  4: required string currentPlayer,
  5: required i32 military,
  6: required list<i32> militaryPenalties,
  7: required list<SevenWondersSlot> board,
  8: required list<string> draftPool,
  9: required i32 draftStep,
  10: required list<string> progressTokens,
  11: required list<string> pendingOptions,
  12: required list<SevenWondersMove> legalMoves,
  13: required list<string> discard,
  14: required i32 builtWonderCount,
  15: required list<SevenWondersAction> activityLog,
  16: optional SevenWondersAction lastAction,
  17: optional types.ISODateTime turnDeadline,
  18: required i32 turnTimeoutMs,
  19: required map<string,room.RoomPlayer> players,
  20: required list<string> playerOrder,
  21: required string starterChooser,
}

struct SevenWondersRoomView {
  1: required string roomID,
  2: required string matchID,
  3: required string playerId,
  4: required string ownerID,
  5: required types.Visibility visibility,
  6: required SevenWondersRoomData roomData,
  7: required map<string,SevenWondersPlayerState> playerData,
  8: optional SevenWondersResult result,
}

struct SevenWondersReplaySnapshot {
  1: required i32 seq,
  2: required i32 totalEvents,
  3: required SevenWondersRoomData roomData,
  4: required map<string,SevenWondersPlayerState> playersData,
  5: optional SevenWondersResult result,
  6: optional types.ReplayEvent currentEvent,
}

union SevenWondersCommandPayload {
  1: SevenWondersDecision draftWonder,
  2: SevenWondersDecision playBuilding,
  3: SevenWondersDecision chooseProgress,
  4: SevenWondersDecision chooseStarter,
  5: SevenWondersDecision resolveWonder,
}
