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

    int a3[] = {1000};
    CHECK_EQ_INT(countOfPairs(a3, 1), 1001);

    int a4[] = {100, 100};
    CHECK_EQ_INT(countOfPairs(a4, 2), 5151);

    int a5[] = {1, 1};
    CHECK_EQ_INT(countOfPairs(a5, 2), 3);

    puts("3251. Find the Count of Monotonic Pairs II: OK");
    return 0;
}
