#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minIncrements(int n, int *cost, int costSize);

int main(void)
{
    int c1[] = {1, 5, 2, 2, 3, 3, 1};
    CHECK_EQ_INT(minIncrements(7, c1, 7), 6);

    int c2[] = {5, 1, 2};
    CHECK_EQ_INT(minIncrements(3, c2, 3), 1);

    int c3[] = {7};
    CHECK_EQ_INT(minIncrements(1, c3, 1), 0);

    int c4[] = {1, 1, 1};
    CHECK_EQ_INT(minIncrements(3, c4, 3), 0);

    int c5[] = {1, 1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(minIncrements(7, c5, 7), 5);

    puts("2673. Make Costs of Paths Equal in a Binary Tree: OK");
    return 0;
}
