#include "test_util.h"

int trap(int *height, int heightSize);

int main(void)
{
    int a1[] = {0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1};
    CHECK_EQ_INT(trap(a1, 12), 6);

    int a2[] = {4, 2, 0, 3, 2, 5};
    CHECK_EQ_INT(trap(a2, 6), 9);

    int a3[] = {1};
    CHECK_EQ_INT(trap(a3, 1), 0);

    int a4[] = {3, 2, 2, 3};
    CHECK_EQ_INT(trap(a4, 4), 2);

    puts("42. Trapping Rain Water: OK");
    return 0;
}
