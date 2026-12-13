typedef struct {
  InputApi *api;
  u32 current[4];
  u32 old[4];
} Joy;

u32 Joy_read_JOY0_PRESSED(Joy *joy) {
  joy->old[0] = joy->current[0];
  joy->current[0] = joy->api->readJoy0(joy->api).raw;
  return joy->current[0];
}

u32 Joy_read_JOY0_DOWN(Joy *joy) {
  return joy->current[0] & ~joy->old[0];
}

u32 Joy_read_JOY0_UP(Joy *joy) {
  return joy->old[0] & ~joy->current[0];
}

Joy Joy_create(InputApi *api) {
  return (Joy) {
    .api = api
  };
}
