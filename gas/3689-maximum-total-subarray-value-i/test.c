#include <stdbool.h>
#include "test_util.h"

long long maxTotalValue(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 3, 2};
    CHECK_EQ_INT(maxTotalValue(a, 3, 2), 4);

    int b[] = {4, 2, 5, 1};
    CHECK_EQ_INT(maxTotalValue(b, 4, 3), 12);

    int c[] = {7};
    CHECK_EQ_INT(maxTotalValue(c, 1, 5), 0);

    int d[] = {0, 1000000000};
    CHECK_EQ_INT(maxTotalValue(d, 2, 100000), 1000000000LL * 100000);

    puts("3689. Maximum Total Subarray Value I: OK");
    return 0;
}
