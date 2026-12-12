#include "test_util.h"

int maxSizeSlices(int *slices, int slicesSize);

int main(void)
{
    int a[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxSizeSlices(a, 6), 10);

    int b[] = {8, 9, 8, 6, 1, 1};
    CHECK_EQ_INT(maxSizeSlices(b, 6), 16);

    int c[] = {4, 1, 2, 5, 8, 3, 1, 9, 7};
    CHECK_EQ_INT(maxSizeSlices(c, 9), 21);

    int d[] = {3, 1, 2};
    CHECK_EQ_INT(maxSizeSlices(d, 3), 3);
    puts("1388. Pizza With 3n Slices: OK");
    return 0;
}
