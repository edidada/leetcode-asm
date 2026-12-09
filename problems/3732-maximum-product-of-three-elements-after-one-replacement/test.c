#include <stdbool.h>
#include "test_util.h"

long long maxProduct(int *nums, int numsSize);

int main(void)
{
    int a[] = {-5, 7, 0};
    CHECK_EQ_INT(maxProduct(a, 3), 3500000);
    int b[] = {-4, -2, -1, -3};
    CHECK_EQ_INT(maxProduct(b, 4), 1200000);
    int c[] = {0, 10, 0};
    CHECK_EQ_INT(maxProduct(c, 3), 0);
    int d[] = {1, 2, 3};
    CHECK_EQ_INT(maxProduct(d, 3), 600000);
    int e[] = {100000, 100000, 100000};
    CHECK_EQ_INT(maxProduct(e, 3), 1000000000000000LL);

    puts("3732. Maximum Product of Three Elements After One Replacement: OK");
    return 0;
}
