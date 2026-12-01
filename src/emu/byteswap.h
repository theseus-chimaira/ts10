/* Private TS10 byte swapping routines.
 *
 * Do not use libc's reserved __bswap names or header guards. In
 * particular, glibc can include its byte swapping declarations
 * indirectly through stdlib.h and sys/types.h.
 * Unsigned shifts are portable and modern compilers recognize these
 * expressions as byte swap instructions where available.
 */
#ifndef TS10_BYTESWAP_H
#define TS10_BYTESWAP_H

static inline uint16 ts10_bswap_16(uint16 x)
{
    return (uint16)((x >> 8) | (x << 8));
}

static inline uint32 ts10_bswap_32(uint32 x)
{
    return ((x & 0xFF000000U) >> 24)
         | ((x & 0x00FF0000U) >> 8)
         | ((x & 0x0000FF00U) << 8)
         | ((x & 0x000000FFU) << 24);
}

static inline uint64 ts10_bswap_64(uint64 x)
{
    return ((uint64)ts10_bswap_32((uint32)x) << 32)
         | (uint64)ts10_bswap_32((uint32)(x >> 32));
}

#endif /* TS10_BYTESWAP_H */
