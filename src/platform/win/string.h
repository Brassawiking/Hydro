string_utf8 Win_convertWideToUtf8(wchar_t *value) {
  s32 size = WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, value, -1, NULL, 0, NULL, NULL);

  if (!size) {
    Log_error("Failed conversion");
    return NULL;
  }

  string_utf8 result = Memory_request(size);

  if (!result) {
    Log_error("Failed conversion");
    return NULL;
  }

  if (!WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, value, -1, (char *)result, size, NULL, NULL)) {
    Memory_release(result);
    Log_error("Failed conversion");
    return NULL;
  }

  return result;
}

wchar_t* Win_convertUtf8ToWide(string_utf8 value) {
  s32 size = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (char *)value, -1, NULL, 0);

  if (!size) {
    Log_error("Failed conversion");
    return NULL;
  }

  wchar_t *result = Memory_request(size * sizeof(wchar_t));

  if (!result) {
    Log_error("Failed conversion");
    return NULL;
  }

  if (!MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (char *)value, -1, result, size)) {
    Memory_release(result);
    Log_error("Failed conversion");
    return NULL;
  }

  return result;
}
