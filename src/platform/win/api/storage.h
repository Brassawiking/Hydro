u8* Win_readFile(StorageApi *api, string_utf8 path) {
  wchar_t *widePath = Win_convertUtf8ToWide(path);
  FILE *file = _wfopen(widePath, L"rb");
  Memory_release(widePath);
  
  u8 *result = File_readContent(file);
  fclose(file);

  return result;
}

StorageApi Win_createStorageApi() {
  return (StorageApi) {
    .readFile = Win_readFile
  };
}
