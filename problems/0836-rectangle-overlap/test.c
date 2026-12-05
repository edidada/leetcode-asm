#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {0, 0, 2, 2};
    int b1[] = {1, 1, 3, 3};
    CHECK(isRectangleOverlap(a1, 4, b1, 4));

    int a2[] = {0, 0, 1, 1};
    int b2[] = {1, 0, 2, 1};
    CHECK(!isRectangleOverlap(a2, 4, b2, 4));

    int a3[] = {0, 0, 1, 1};
    int b3[] = {2, 2, 3, 3};
    CHECK(!isRectangleOverlap(a3, 4, b3, 4));

    int a4[] = {-3, -3, 3, 3};
    int b4[] = {-1, -1, 1, 1};
    CHECK(isRectangleOverlap(a4, 4, b4, 4));

    int a5[] = {0, 0, 2, 2};
    int b5[] = {0, 2, 2, 4};
    CHECK(!isRectangleOverlap(a5, 4, b5, 4));

    puts("836. Rectangle Overlap: OK");
    return 0;
}
