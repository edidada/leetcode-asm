#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long findScore(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 1, 3, 4, 5, 2};
    CHECK_EQ_INT(findScore(a, 6), 7);

    int b[] = {2, 3, 5, 1, 3, 2};
    CHECK_EQ_INT(findScore(b, 6), 5);

    int c[] = {1};
    CHECK_EQ_INT(findScore(c, 1), 1);

    int d[] = {5, 5, 5};
    CHECK_EQ_INT(findScore(d, 3), 10);

    puts("2593. Find Score of an Array After Marking All Elements: OK");
    return 0;
}
