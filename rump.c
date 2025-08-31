#include <stdio.h>
#include <inttypes.h>

int main(void) {
    // Use 128-bit integers to avoid overflow
    __int128 x = 77617;
    __int128 y = 33096;

    __int128 x2 = x * x;
    __int128 y2 = y * y;
    __int128 y4 = y2 * y2;
    __int128 y6 = y4 * y2;
    __int128 y8 = y4 * y4;

    __int128 term1 = ( (__int128)1335 - 4 * x2 ) * y6;
    __int128 term2 = 4 * x2 * ( 11 * x2 * y2 - 121 * y4 - 2 );
    __int128 term3 = 22 * y8;

    __int128 value = term1 + term2 + term3;

    // Print __int128 by converting to string
    char buf[128];
    int idx = sizeof(buf) - 1;
    buf[idx] = '\0';
    int neg = value < 0;
    if (neg) value = -value;

    if (value == 0) {
        puts("0");
        return 0;
    }

    while (value > 0 && idx > 0) {
        int digit = (int)(value % 10);
        value /= 10;
        buf[--idx] = (char)('0' + digit);
    }
    if (neg) buf[--idx] = '-';

    puts(&buf[idx]);
    return 0;
}
