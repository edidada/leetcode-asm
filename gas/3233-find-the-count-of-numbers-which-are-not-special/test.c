#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int nonSpecialCount(int l, int r);

int main(void)
{
    CHECK_EQ_INT(nonSpecialCount(1, 10), 8);
    CHECK_EQ_INT(nonSpecialCount(4, 4), 0);
    CHECK_EQ_INT(nonSpecialCount(5, 5), 1);
    CHECK_EQ_INT(nonSpecialCount(1, 1), 1);
    CHECK_EQ_INT(nonSpecialCount(1, 100), 96);
    CHECK_EQ_INT(nonSpecialCount(1000000000, 1000000000), 1);

    puts("3233. Find the Count of Numbers Which Are Not Special: OK");
    return 0;
}
