#include <stdbool.h>
#include "test_util.h"

bool isMiddleElementUnique(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 3};
    CHECK_EQ_INT(isMiddleElementUnique(a, 3), 1);
    int b[] = {1, 2, 2};
    CHECK_EQ_INT(isMiddleElementUnique(b, 3), 0);
    int c[] = {5};
    CHECK_EQ_INT(isMiddleElementUnique(c, 1), 1);
    int d[] = {7, 7, 7};
    CHECK_EQ_INT(isMiddleElementUnique(d, 3), 0);

    puts("3978. Unique Middle Element: OK");
    return 0;
}