volatile const char *Debug_currentCheckpointFile = NULL;
volatile u64 Debug_currentCheckpointLine = 0;

#define Debug_checkpoint() do { Debug_currentCheckpointFile = __FILE__; Debug_currentCheckpointLine = __LINE__; } while (0)
