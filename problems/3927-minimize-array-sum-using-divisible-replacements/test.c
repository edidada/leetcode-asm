#include <stdbool.h>
#include "test_util.h"

long long minArraySum(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 6, 2};
    CHECK_EQ_INT(minArraySum(a, 3), 7);
    int b[] = {2, 4, 8};
    CHECK_EQ_INT(minArraySum(b, 3), 6);
    int c[] = {5, 5};
    CHECK_EQ_INT(minArraySum(c, 2), 10);
    int d[] = {6, 10};
    CHECK_EQ_INT(minArraySum(d, 2), 16);
    int e[] = {1};
    CHECK_EQ_INT(minArraySum(e, 1), 1);

    puts("3927. Minimize Array Sum Using Divisible Replacements: OK");
    return 0;
}