#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 2, 1, 4, 5};
    CHECK_EQ_INT(maxOperations(a1, 5), 2);

    int a2[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(maxOperations(a2, 5), 2);

    int a3[] = {5, 6, 7, 8};
    CHECK_EQ_INT(maxOperations(a3, 4), 1);

    int a4[] = {1, 2};
    CHECK_EQ_INT(maxOperations(a4, 2), 1);

    int a5[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxOperations(a5, 4), 2);

    puts("3038. Maximum Number of Operations With the Same Score I: OK");
    return 0;
}
