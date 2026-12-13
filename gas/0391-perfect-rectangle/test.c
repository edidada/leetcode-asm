#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {1, 1, 3, 3};
    int a1[] = {3, 1, 4, 2};
    int a2[] = {3, 2, 4, 4};
    int a3[] = {1, 3, 2, 4};
    int a4[] = {2, 3, 3, 4};
    int *a[] = {a0, a1, a2, a3, a4};
    int ac[] = {4, 4, 4, 4, 4};
    CHECK(isRectangleCover(a, 5, ac));

    int b0[] = {1, 1, 2, 3};
    int b1[] = {1, 3, 2, 4};
    int b2[] = {3, 1, 4, 2};
    int b3[] = {3, 2, 4, 4};
    int *b[] = {b0, b1, b2, b3};
    int bc[] = {4, 4, 4, 4};
    CHECK(!isRectangleCover(b, 4, bc));

    int c0[] = {1, 1, 3, 3};
    int c1[] = {3, 1, 4, 2};
    int c2[] = {1, 3, 2, 4};
    int *c[] = {c0, c1, c2};
    int cc[] = {4, 4, 4};
    CHECK(!isRectangleCover(c, 3, cc));

    int d0[] = {1, 1, 3, 3};
    int *d[] = {d0};
    int dc[] = {4};
    CHECK(isRectangleCover(d, 1, dc));

    puts("391. Perfect Rectangle: OK");
    return 0;
}