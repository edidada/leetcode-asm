#include "test_util.h"

int maxLength(int *nums, int numsSize);

int main(void)
{
    int a[] = {4, 2, 5, 3, 5};
    int b[] = {1, 2, 3};
    int c[] = {5, 4, 3};
    int d[] = {1};

    CHECK_EQ_INT(maxLength(a, 5), 3);
    CHECK_EQ_INT(maxLength(b, 3), 3);
    CHECK_EQ_INT(maxLength(c, 3), 1);
    CHECK_EQ_INT(maxLength(d, 1), 1);

    puts("3523. Make Array Non-decreasing: OK");
    return 0;
}
