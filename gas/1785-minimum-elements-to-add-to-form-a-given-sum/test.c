#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minElements(int *nums, int numsSize, int limit, int goal);

int main(void)
{
    int a1[] = {1, -1, 1};
    CHECK_EQ_INT(minElements(a1, 3, 3, -4), 2);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minElements(a2, 4, 2, 1), 2);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minElements(a3, 4, 100, 1), 1);

    int a4[] = {3};
    CHECK_EQ_INT(minElements(a4, 1, 3, 7), 2);

    int a5[] = {0};
    CHECK_EQ_INT(minElements(a5, 1, 5, 0), 0);

    int a6[] = {-5};
    CHECK_EQ_INT(minElements(a6, 1, 2, 5), 5);

    puts("1785. Minimum Elements to Add to Form a Given Sum: OK");
    return 0;
}
