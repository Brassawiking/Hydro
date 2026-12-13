LONG WINAPI Win_crashHandler(EXCEPTION_POINTERS *info)
{
  EXCEPTION_RECORD *e = info->ExceptionRecord;

  const u32 messageSize = 2048;
  u8 message[messageSize];

  switch (e->ExceptionCode) {
    case EXCEPTION_ACCESS_VIOLATION: {
      string_utf8 operation = UTF8("Unknown");
      string_utf8 cause = UTF8("Invalid memory access");

      if (e->NumberParameters >= 2) {
        switch (e->ExceptionInformation[0]) {
          case 0:
            operation = UTF8("Read");
            break;
          case 1:
            operation = UTF8("Write");
            break;
          case 8:
            operation = UTF8("Instruction fetch");
            break;
        }

        if (e->ExceptionInformation[1] == 0) {
          cause = UTF8("Null pointer access");
        } else if (e->ExceptionInformation[1] < 0x10000) {
          cause = UTF8("Potential null pointer access");
        }
      }

      sprintf_s(
        (char*)message, 
        messageSize, 
        "Last checkpoint: %s:%llu\n%s: %s\n", 
        Debug_currentCheckpointFile, 
        Debug_currentCheckpointLine, 
        cause, 
        operation
      );
      break;
    }
      
    default:
      sprintf_s(
        (char*)message, 
        messageSize, 
        "Last checkpoint: %s:%llu\nException code: 0x%08lX\n", 
        Debug_currentCheckpointFile, 
        Debug_currentCheckpointLine, 
        e->ExceptionCode
      );
      break;
  }

  printf("[CRASH]\n%s\n", message);
  MessageBoxW(NULL, Win_convertUtf8ToWide(message), L"Looks like Hydro crashed 😢", MB_OK | MB_ICONERROR);
  return EXCEPTION_EXECUTE_HANDLER;
}