#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long makeIntegerBeautiful(long long n, int target);

int main(void)
{
    CHECK_EQ_INT(makeIntegerBeautiful(16, 6), 4);
    CHECK_EQ_INT(makeIntegerBeautiful(467, 6), 33);
    CHECK_EQ_INT(makeIntegerBeautiful(1, 1), 0);
    CHECK_EQ_INT(makeIntegerBeautiful(10, 1), 0);
    CHECK_EQ_INT(makeIntegerBeautiful(500, 5), 0);
    CHECK_EQ_INT(makeIntegerBeautiful(99, 1), 1);
    CHECK_EQ_INT(makeIntegerBeautiful(999, 1), 1);
    CHECK_EQ_INT(makeIntegerBeautiful(19, 1), 81);
    CHECK_EQ_INT(makeIntegerBeautiful(1234, 2), 766);
    CHECK_EQ_INT(makeIntegerBeautiful(109, 1), 891);
    CHECK_EQ_INT(makeIntegerBeautiful(999999999999LL, 1), 1);

    puts("2457. Minimum Addition to Make Integer Beautiful: OK");
    return 0;
}
