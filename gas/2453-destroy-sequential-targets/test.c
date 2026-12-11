#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int destroyTargets(int *nums, int numsSize, int space);

int main(void)
{
    int a1[] = {3, 7, 8, 1, 1, 5};
    CHECK_EQ_INT(destroyTargets(a1, 6, 2), 1);

    int a2[] = {1, 3, 5, 7};
    CHECK_EQ_INT(destroyTargets(a2, 4, 1), 1);

    int a3[] = {2, 4, 6};
    CHECK_EQ_INT(destroyTargets(a3, 3, 100), 2);

    int a4[] = {5, 9, 13, 17};
    CHECK_EQ_INT(destroyTargets(a4, 4, 4), 5);

    int a5[] = {1, 5, 9};
    CHECK_EQ_INT(destroyTargets(a5, 3, 4), 1);

    puts("2453. Destroy Sequential Targets: OK");
    return 0;
}
