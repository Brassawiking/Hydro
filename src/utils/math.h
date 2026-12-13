// TODO: Hitta bättre name/ställe för denna
#define SIGN_EXTEND(value, signBit) (((value) ^ (signBit)) - (signBit))

inline u64 Math_max(u64 a, u64 b)
{
  return (a > b) ? a : b;
}
