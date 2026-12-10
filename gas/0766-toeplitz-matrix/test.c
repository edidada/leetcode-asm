#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r1[] = {1, 2, 3, 4};
    int r2[] = {5, 1, 2, 3};
    int r3[] = {9, 5, 1, 2};
    int *m1[] = {r1, r2, r3};
    int c1[] = {4, 4, 4};
    CHECK(isToeplitzMatrix(m1, 3, c1));

    int r4[] = {1, 2};
    int r5[] = {2, 2};
    int *m2[] = {r4, r5};
    int c2[] = {2, 2};
    CHECK(!isToeplitzMatrix(m2, 2, c2));

    int r6[] = {1};
    int *m3[] = {r6};
    int c3[] = {1};
    CHECK(isToeplitzMatrix(m3, 1, c3));

    int r7[] = {1, 2};
    int r8[] = {3, 1};
    int *m4[] = {r7, r8};
    int c4[] = {2, 2};
    CHECK(isToeplitzMatrix(m4, 2, c4));

    puts("766. Toeplitz Matrix: OK");
    return 0;
}
