#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumScore(int a, int b, int c);

int main(void)
{
    CHECK_EQ_INT(maximumScore(2, 4, 6), 6);
    CHECK_EQ_INT(maximumScore(4, 4, 6), 7);
    CHECK_EQ_INT(maximumScore(1, 8, 8), 8);
    CHECK_EQ_INT(maximumScore(1, 2, 1), 2);
    CHECK_EQ_INT(maximumScore(10, 10, 10), 15);
    CHECK_EQ_INT(maximumScore(1, 1, 1), 1);

    puts("1753. Maximum Score From Removing Stones: OK");
    return 0;
}
