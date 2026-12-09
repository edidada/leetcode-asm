#include <stdbool.h>
#include "test_util.h"

int firstStableIndex(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {10, 1, 5, 20, 3};
    CHECK_EQ_INT(firstStableIndex(a, 5, 8), 2);
    int b[] = {5, 1};
    CHECK_EQ_INT(firstStableIndex(b, 2, 3), -1);
    int c[] = {10, 1, 5, 20, 3};
    CHECK_EQ_INT(firstStableIndex(c, 5, 9), 0);
    int d[] = {7, 7, 7};
    CHECK_EQ_INT(firstStableIndex(d, 3, 0), 0);
    int e[] = {3, 3};
    CHECK_EQ_INT(firstStableIndex(e, 2, 0), 0);

    puts("3904. Smallest Stable Index II: OK");
    return 0;
}