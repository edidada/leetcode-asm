#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumBoxes(int *apple, int appleSize, int *capacity, int capacitySize);

int main(void)
{
    int a1[] = {1, 3, 2};
    int c1[] = {4, 3, 1, 5, 2};
    CHECK_EQ_INT(minimumBoxes(a1, 3, c1, 5), 2);

    int a2[] = {2, 3};
    int c2[] = {3, 2, 1};
    CHECK_EQ_INT(minimumBoxes(a2, 2, c2, 3), 2);

    int a3[] = {1};
    int c3[] = {1};
    CHECK_EQ_INT(minimumBoxes(a3, 1, c3, 1), 1);

    int a4[] = {10, 10};
    int c4[] = {30, 10, 10};
    CHECK_EQ_INT(minimumBoxes(a4, 2, c4, 3), 1);

    puts("3074. Apple Redistribution into Boxes: OK");
    return 0;
}
