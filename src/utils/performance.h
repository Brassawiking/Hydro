u64 getTimeNs()
{
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);

  return (u64)ts.tv_sec * 1000000000ULL + ts.tv_nsec;
}
