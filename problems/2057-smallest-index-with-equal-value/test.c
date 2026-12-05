#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int smallestEqual(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 2};
    CHECK_EQ_INT(smallestEqual(a1, 3), 0);

    int a2[] = {4, 3, 2, 1};
    CHECK_EQ_INT(smallestEqual(a2, 4), 2);

    int a3[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 0};
    CHECK_EQ_INT(smallestEqual(a3, 10), -1);

    int a4[] = {1};
    CHECK_EQ_INT(smallestEqual(a4, 1), -1);

    int a5[] = {0};
    CHECK_EQ_INT(smallestEqual(a5, 1), 0);

    int a6[] = {2, 1, 0};
    CHECK_EQ_INT(smallestEqual(a6, 3), 1);

    puts("2057. Smallest Index With Equal Value: OK");
    return 0;
}
