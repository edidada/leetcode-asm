#include "test_util.h"

int rob2(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, 2};
    CHECK_EQ_INT(rob2(a, 3), 3);

    int b[] = {1, 2, 3, 1};
    CHECK_EQ_INT(rob2(b, 4), 4);

    int c[] = {1};
    CHECK_EQ_INT(rob2(c, 1), 1);

    int d[] = {1, 2};
    CHECK_EQ_INT(rob2(d, 2), 2);

    int e[] = {1, 2, 3};
    CHECK_EQ_INT(rob2(e, 3), 3);

    puts("213. House Robber II: OK");
    return 0;
}
