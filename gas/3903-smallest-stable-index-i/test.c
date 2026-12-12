#include <stdbool.h>
#include "test_util.h"

int firstStableIndex(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 3, 2};
    CHECK_EQ_INT(firstStableIndex(a, 3, 1), 0);
    int b[] = {5, 1, 4};
    CHECK_EQ_INT(firstStableIndex(b, 3, 2), 2);
    int c[] = {2, 2};
    CHECK_EQ_INT(firstStableIndex(c, 2, 0), 0);
    int d[] = {100, 1, 1};
    CHECK_EQ_INT(firstStableIndex(d, 3, 50), -1);
    int e[] = {3};
    CHECK_EQ_INT(firstStableIndex(e, 1, 5), 0);

    puts("3903. Smallest Stable Index I: OK");
    return 0;
}