#include <stdbool.h>
#include "test_util.h"

int minimumK(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 7, 5};
    CHECK_EQ_INT(minimumK(a, 3), 3);
    int b[] = {1};
    CHECK_EQ_INT(minimumK(b, 1), 1);
    int c[] = {10, 10};
    CHECK_EQ_INT(minimumK(c, 2), 3);
    int d[] = {1000000000};
    CHECK_EQ_INT(minimumK(d, 1), 1000);
    int e[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minimumK(e, 4), 2);

    puts("3824. Minimum K to Reduce Array Within Limit: OK");
    return 0;
}