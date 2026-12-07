#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distributeCandies(int n, int limit);

int main(void)
{
    CHECK_EQ_INT(distributeCandies(5, 2), 3);
    CHECK_EQ_INT(distributeCandies(3, 3), 10);
    CHECK_EQ_INT(distributeCandies(4, 1), 0);
    CHECK_EQ_INT(distributeCandies(3, 2), 7);
    CHECK_EQ_INT(distributeCandies(1, 1), 3);
    CHECK_EQ_INT(distributeCandies(0, 0), 1);

    puts("2928. Distribute Candies Among Children I: OK");
    return 0;
}
