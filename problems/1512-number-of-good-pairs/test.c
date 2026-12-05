#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numIdenticalPairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 1, 1, 3};
    CHECK_EQ_INT(numIdenticalPairs(a1, 6), 4);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(numIdenticalPairs(a2, 4), 6);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(numIdenticalPairs(a3, 3), 0);

    int a4[] = {1, 1};
    CHECK_EQ_INT(numIdenticalPairs(a4, 2), 1);

    int a5[] = {5, 5, 5, 5, 5};
    CHECK_EQ_INT(numIdenticalPairs(a5, 5), 10);

    puts("1512. Number of Good Pairs: OK");
    return 0;
}
