#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumArrayLength(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 3, 1};
    CHECK_EQ_INT(minimumArrayLength(a1, 4), 1);

    int a2[] = {5, 5, 5, 10, 5};
    CHECK_EQ_INT(minimumArrayLength(a2, 5), 2);

    int a3[] = {2, 3, 4};
    CHECK_EQ_INT(minimumArrayLength(a3, 3), 1);

    int a4[] = {3, 3, 6};
    CHECK_EQ_INT(minimumArrayLength(a4, 3), 1);

    int a5[] = {7};
    CHECK_EQ_INT(minimumArrayLength(a5, 1), 1);

    int a6[] = {6, 10, 15};
    CHECK_EQ_INT(minimumArrayLength(a6, 3), 1);

    puts("3012. Minimize Length of Array Using Operations: OK");
    return 0;
}
