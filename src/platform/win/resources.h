typedef struct {
  char *text;
  u32 size;
} Win_TextResource;

Win_TextResource Win_getTextResource(u16 resourceId) {
  HRSRC resource = FindResource(NULL, MAKEINTRESOURCE(resourceId), RT_RCDATA);
  HGLOBAL loaded = LoadResource(NULL, resource);

  return (Win_TextResource) {
    .text = LockResource(loaded),
    .size = SizeofResource(NULL, resource)
  };
}
