typedef struct Memory_Header Memory_Header;
struct Memory_Header {
  union {
    struct {
      u64 id;
      u64 size;
      char *file;
      u64 line;
      u64 timestamp;
      u64 checksum;
      Memory_Header *prev;
      Memory_Header *next;

      u64 claimCount;
      u64 releaseCount;
      char *lastClaimFile;
      u64 lastClaimLine;
      u64 lastClaimTimestamp;
      char *lastReleaseFile;
      u64 lastReleaseLine;
      u64 lastReleaseTimestamp;
    };
    u8 __header_size__[128];
  };
};
u8 Memory_assert_sizeof_MemoryHeader[(sizeof(Memory_Header) == 128) ? 1 : -1];

struct {
  u64 allocationIdGenerator;
  Memory_Header *current;

  u64 allocationCount;
  u64 currentAllocationTotal;
  u64 currentUserAllocationTotal;
  u64 maxAllocationTotal;
  u64 maxUserAllocationTotal;
} Memory_context = {0};

inline u64 Memory_checksum(Memory_Header *header) {
  return 0xDEADBEEFCAFEBABEULL
    ^ header->id
    ^ header->size
    ^ (u64)header->file
    ^ header->line
    ^ header->timestamp;
}

inline void Memory_printHeader(Memory_Header *header) {
  printf(
    "- ID %llu | %llu bytes | Checksum 0x%llx | %s"
    "  Request: %s:%llu\n"
    "  Last claim: %s:%llu\n"
    "  Last release: %s:%llu\n"
    "  Claims remaining: %llu\n"
    ,
    header->id,
    header->size,
    header->checksum,
    asctime(localtime((time_t[]){header->timestamp})), // Adds newline
    
    header->file,
    header->line,
    
    header->lastClaimFile,
    header->lastClaimLine,
    
    header->lastReleaseFile,
    header->lastReleaseLine,

    header->claimCount - header->releaseCount
  );
}

#define Memory_request(size) Memory_request_impl((u64)(size), __FILE__, __LINE__)
void *Memory_request_impl(u64 size, char *file, u64 line) {
  u64 allocationSize = sizeof(Memory_Header) + size;
  u64 timestamp = (u64)time(NULL);

  Memory_Header *header = malloc(allocationSize);
  if (!header)
  {
    return NULL;
  }

  ++Memory_context.allocationCount;

  Memory_context.currentAllocationTotal += allocationSize;
  Memory_context.maxAllocationTotal = Math_max(
    Memory_context.currentAllocationTotal,
    Memory_context.maxAllocationTotal
  );

  Memory_context.currentUserAllocationTotal += size;
  Memory_context.maxUserAllocationTotal = Math_max(
    Memory_context.currentUserAllocationTotal,
    Memory_context.maxUserAllocationTotal
  );

  header->id = Memory_context.allocationIdGenerator++;
  header->size = size;
  header->file = file;
  header->line = line;
  header->timestamp = timestamp;
  header->checksum = Memory_checksum(header);

  header->prev = Memory_context.current;
  header->next = NULL;

  header->claimCount = 1;
  header->releaseCount = 0;
  header->lastClaimFile = file;
  header->lastClaimLine = line;
  header->lastClaimTimestamp = timestamp;
  header->lastReleaseFile = NULL;
  header->lastReleaseLine = 0;
  header->lastReleaseTimestamp = 0;

  if (!Memory_context.current) {
    Memory_context.current = header;
  } else {
    Memory_context.current->next = header;
    Memory_context.current = header;
  }

  return (void *)(header + 1);
}

#define Memory_claim(ptr) Memory_claim_impl((ptr), __FILE__, __LINE__)
void Memory_claim_impl(void *ptr, char *file, u64 line) {
  if (!ptr) return;

  Memory_Header *header = (Memory_Header *)ptr - 1;

  if (header->checksum != Memory_checksum(header)) {
    printf("🚩 Corrupted memory header detected!\n");
    Memory_printHeader(header);
  }

  header->claimCount++;
  header->lastClaimFile = file;
  header->lastClaimLine = line;
  header->lastClaimTimestamp = (u64)time(NULL);
}


#define Memory_release(ptr) Memory_release_impl((ptr), __FILE__, __LINE__)
void Memory_release_impl(void *ptr, char *file, u64 line) {
  if (!ptr)return;

  Memory_Header *header = (Memory_Header *)ptr - 1;

  if (header->checksum != Memory_checksum(header)) {
    printf("🚩 Corrupted memory header detected!\n");
    Memory_printHeader(header);
  }

  header->releaseCount++;
  header->lastReleaseFile = file;
  header->lastReleaseLine = line;
  header->lastReleaseTimestamp = (u64)time(NULL);

  if (header->releaseCount < header->claimCount) return;

  if (header->prev) {
    header->prev->next = header->next;
  }

  if (header->next) {
    header->next->prev = header->prev;
  } else {
    Memory_context.current = header->prev;
  }

  Memory_context.currentAllocationTotal -= sizeof(Memory_Header) + header->size;
  Memory_context.currentUserAllocationTotal -= header->size;

  free(header);
}

u64 Memory_sizeof(void *ptr) {
  if (!ptr) return 0;

  Memory_Header *header = (Memory_Header *)ptr - 1;

  if (header->checksum != Memory_checksum(header)) {
    printf("🚩 Invalid header for checking memory size!\n");
    return 0;
  }

  return header->size;
}

void Memory_debug() {
  printf("\n");
  printf("### MEMORY DEBUG ###\n");

  printf("Number of allocations: %llu\n", Memory_context.allocationCount);
  printf("Max total allocation: %llu bytes (%.2f KiB)\n", Memory_context.maxAllocationTotal, Memory_context.maxAllocationTotal / 1024.0);
  printf("Max total user allocation: %llu bytes (%.2f KiB)\n", Memory_context.maxUserAllocationTotal, Memory_context.maxUserAllocationTotal / 1024.0);

  if (Memory_context.current) {
    printf("🚩 Memory leaks detected!\n");

    Memory_Header *header = Memory_context.current;
    while (header) {
      Memory_printHeader(header);
      printf("\n");
      header = header->prev;
    }
  } else {
    printf("✅ No memory leaks detected!\n");
  }

  printf("### END MEMORY DEBUG ###\n");
}
