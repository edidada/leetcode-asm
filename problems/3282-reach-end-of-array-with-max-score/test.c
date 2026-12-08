#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long findMaximumScore(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 2};
    CHECK_EQ_INT(findMaximumScore(a1, 3), 4);

    int a2[] = {5, 1, 1, 1};
    CHECK_EQ_INT(findMaximumScore(a2, 4), 15);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findMaximumScore(a3, 5), 10);

    int a4[] = {4, 3, 2, 1};
    CHECK_EQ_INT(findMaximumScore(a4, 4), 12);

    int a5[] = {1};
    CHECK_EQ_INT(findMaximumScore(a5, 1), 0);

    int a6[] = {0, 0, 0};
    CHECK_EQ_INT(findMaximumScore(a6, 3), 0);

    int a7[] = {2, 1, 5, 2, 3};
    CHECK_EQ_INT(findMaximumScore(a7, 5), 14);

    puts("3282. Reach End of Array With Max Score: OK");
    return 0;
}
