#include <stdbool.h>
#include "test_util.h"

int minMergedInteger(int *nums, int numsSize);

int main(void)
{
    int a[] = {23, 55, 42, 21};
    CHECK_EQ_INT(minMergedInteger(a, 4), 2355);
    int b[] = {34, 7, 11, 11};
    CHECK_EQ_INT(minMergedInteger(b, 4), 347);
    int c[] = {1, 0, 9, 9};
    CHECK_EQ_INT(minMergedInteger(c, 4), 10);

    puts("4097. Minimum Value of Merged Integers: OK");
    return 0;
}