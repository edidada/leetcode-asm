#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumTop(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {5, 2, 2, 4, 0, 6};
    CHECK_EQ_INT(maximumTop(a1, 6, 4), 5);

    int a2[] = {2};
    CHECK_EQ_INT(maximumTop(a2, 1, 1), -1);
    CHECK_EQ_INT(maximumTop(a2, 1, 2), 2);
    CHECK_EQ_INT(maximumTop(a2, 1, 7), -1);

    int a3[] = {1, 2};
    CHECK_EQ_INT(maximumTop(a3, 2, 1), 2);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(maximumTop(a4, 3, 3), 2);

    int a5[] = {5, 2, 3};
    CHECK_EQ_INT(maximumTop(a5, 3, 2), 5);

    puts("2202. Maximize the Topmost Element After K Moves: OK");
    return 0;
}
