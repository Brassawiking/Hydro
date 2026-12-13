u8* File_readContent(FILE *file) {
  if (!file) return NULL;

  if (fseek(file, 0, SEEK_END) != 0) return NULL;

  s64 fileSize = ftell(file);
  if (fileSize < 1) return NULL;

  if (fseek(file, 0, SEEK_SET) != 0) return NULL;

  u8 *content = Memory_request(fileSize);
  if (!content) return NULL;

  if (fread(content, 1, fileSize, file) != fileSize) {
    Memory_release(content);
    return NULL;
  }

  return content;
}