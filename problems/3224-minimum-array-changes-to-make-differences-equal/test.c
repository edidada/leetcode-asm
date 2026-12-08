#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minChanges(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 0, 1, 2, 4, 3};
    int a2[] = {0, 1, 2, 3, 3, 6, 5, 4};
    int a3[] = {1, 2, 3, 4};
    int a4[] = {1, 1, 1, 1};
    int a5[] = {0, 0, 0, 0};

    CHECK_EQ_INT(minChanges(a1, 6, 4), 2);
    CHECK_EQ_INT(minChanges(a2, 8, 6), 2);
    CHECK_EQ_INT(minChanges(a3, 4, 4), 1);
    CHECK_EQ_INT(minChanges(a4, 4, 4), 0);
    CHECK_EQ_INT(minChanges(a5, 4, 1), 0);

    puts("3224. Minimum Array Changes to Make Differences Equal: OK");
    return 0;
}
