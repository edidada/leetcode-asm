#include "test_util.h"

int divide(int dividend, int divisor);

int main(void)
{
    CHECK_EQ_INT(divide(10, 3), 3);
    CHECK_EQ_INT(divide(7, -3), -2);
    CHECK_EQ_INT(divide(0, 1), 0);
    CHECK_EQ_INT(divide(1, 1), 1);
    CHECK_EQ_INT(divide(-1, 1), -1);
    CHECK_EQ_INT(divide(1, -1), -1);
    CHECK_EQ_INT(divide(-2147483648, -1), 2147483647);
    CHECK_EQ_INT(divide(-2147483648, 1), -2147483648);
    CHECK_EQ_INT(divide(-2147483648, 2), -1073741824);
    CHECK_EQ_INT(divide(-2147483648, 3), -715827882);
    CHECK_EQ_INT(divide(2147483647, 1), 2147483647);
    CHECK_EQ_INT(divide(2147483647, -1), -2147483647);
    CHECK_EQ_INT(divide(2147483647, 2), 1073741823);
    CHECK_EQ_INT(divide(-2147483647, 2), -1073741823);

    unsigned seed = 998244353u;
    for (int it = 0; it < 3000; it++) {
        seed = seed * 1103515245u + 12345u;
        int a = (int)(seed >> 8) - (1 << 23);
        seed = seed * 1103515245u + 12345u;
        int b = (int)(seed >> 8) - (1 << 23);
        if (b == 0) {
            b = 1;
        }
        if (a == -2147483648 && b == -1) {
            continue;
        }
        CHECK_EQ_INT(divide(a, b), a / b);
    }

    puts("29. Divide Two Integers: OK");
    return 0;
}
