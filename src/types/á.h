_Static_assert(sizeof("á") == 3, "Expected UTF-8");
_Static_assert((unsigned char)"á"[0] == 0xc3, "Expected UTF-8");
_Static_assert((unsigned char)"á"[1] == 0xa1, "Expected UTF-8");
_Static_assert((unsigned char)"á"[2] == 0x00, "Expected UTF-8");

_Static_assert((unsigned char)__FILE__[sizeof(__FILE__) - 5] == 0xc3, "Expected UTF-8");
_Static_assert((unsigned char)__FILE__[sizeof(__FILE__) - 4] == 0xa1, "Expected UTF-8");
_Static_assert((unsigned char)__FILE__[sizeof(__FILE__) - 3] == 0x2E, "Expected UTF-8");
_Static_assert((unsigned char)__FILE__[sizeof(__FILE__) - 2] == 0x68, "Expected UTF-8");
_Static_assert((unsigned char)__FILE__[sizeof(__FILE__) - 1] == 0x00, "Expected UTF-8");

void á() {
  _Static_assert(sizeof(__func__) == 3, "Expected UTF-8");
  _Static_assert((unsigned char)__func__[0] == 0xc3, "Expected UTF-8");
  _Static_assert((unsigned char)__func__[1] == 0xa1, "Expected UTF-8");
  _Static_assert((unsigned char)__func__[2] == 0x00, "Expected UTF-8");
}