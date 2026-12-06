#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minDeletionBeauty(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 2, 3, 5};
    CHECK_EQ_INT(minDeletionBeauty(a1, 5), 1);

    int a2[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(minDeletionBeauty(a2, 6), 2);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(minDeletionBeauty(a3, 3), 3);

    int a4[] = {1};
    CHECK_EQ_INT(minDeletionBeauty(a4, 1), 1);

    int a5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minDeletionBeauty(a5, 4), 0);

    int a6[] = {0, 0, 0, 0};
    CHECK_EQ_INT(minDeletionBeauty(a6, 4), 4);

    puts("2216. Minimum Deletions to Make Array Beautiful: OK");
    return 0;
}
