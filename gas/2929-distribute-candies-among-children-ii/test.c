#include "test_util.h"

long long distributeCandies(int n, int limit);

int main(void)
{
    CHECK_EQ_INT(distributeCandies(5, 2), 3);
    CHECK_EQ_INT(distributeCandies(3, 3), 10);
    CHECK_EQ_INT(distributeCandies(2, 1), 3);
    CHECK_EQ_INT(distributeCandies(0, 0), 1);
    CHECK_EQ_INT(distributeCandies(1000000000, 1000000000),
                 (long long)1000000001 * 1000000002 / 2);

    puts("2929. Distribute Candies Among Children II: OK");
    return 0;
}
