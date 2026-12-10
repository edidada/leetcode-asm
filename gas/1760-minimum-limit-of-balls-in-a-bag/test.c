#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumSize(int *nums, int numsSize, int maxOperations);

int main(void)
{
    int a1[] = {9};
    CHECK_EQ_INT(minimumSize(a1, 1, 2), 3);

    int a2[] = {2, 4, 8, 2};
    CHECK_EQ_INT(minimumSize(a2, 4, 4), 2);

    int a3[] = {7, 17};
    CHECK_EQ_INT(minimumSize(a3, 2, 2), 7);

    int a4[] = {1};
    CHECK_EQ_INT(minimumSize(a4, 1, 0), 1);

    int a5[] = {10, 10};
    CHECK_EQ_INT(minimumSize(a5, 2, 0), 10);

    puts("1760. Minimum Limit of Balls in a Bag: OK");
    return 0;
}
