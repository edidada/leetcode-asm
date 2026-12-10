#include "test_util.h"

int canJump(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 1, 1, 4};
    CHECK_EQ_INT(canJump(a1, 5), 1);

    int a2[] = {3, 2, 1, 0, 4};
    CHECK_EQ_INT(canJump(a2, 5), 0);

    int a3[] = {0};
    CHECK_EQ_INT(canJump(a3, 1), 1);

    int a4[] = {2, 0, 0};
    CHECK_EQ_INT(canJump(a4, 3), 1);

    puts("55. Jump Game: OK");
    return 0;
}
