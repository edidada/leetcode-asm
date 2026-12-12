#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countOfPairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 2};
    CHECK_EQ_INT(countOfPairs(a1, 3), 4);

    int a2[] = {3, 2, 1};
    CHECK_EQ_INT(countOfPairs(a2, 3), 4);

    int a3[] = {5};
    CHECK_EQ_INT(countOfPairs(a3, 1), 6);

    int a4[] = {1, 1};
    CHECK_EQ_INT(countOfPairs(a4, 2), 3);

    int a5[] = {2, 2};
    CHECK_EQ_INT(countOfPairs(a5, 2), 6);

    puts("3250. Find the Count of Monotonic Pairs I: OK");
    return 0;
}
