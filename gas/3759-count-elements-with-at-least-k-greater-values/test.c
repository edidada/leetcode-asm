#include <stdbool.h>
#include "test_util.h"

int countElements(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {3, 1, 2};
    CHECK_EQ_INT(countElements(a, 3, 1), 2);
    int b[] = {5, 5, 5};
    CHECK_EQ_INT(countElements(b, 3, 2), 0);
    int c[] = {1};
    CHECK_EQ_INT(countElements(c, 1, 0), 1);
    int d[] = {10, 2, 3, 5};
    CHECK_EQ_INT(countElements(d, 4, 2), 2);
    int e[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(countElements(e, 5, 1), 4);

    puts("3759. Count Elements With at Least K Greater Values: OK");
    return 0;
}