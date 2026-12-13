#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int *mat[] = {a0, a1};
    int b0[] = {1, 0};
    int b1[] = {0, 1};
    int *tgt[] = {b0, b1};
    int cols[] = {2, 2};
    CHECK(findRotation(mat, 2, cols, tgt, 2, cols));

    int c0[] = {0, 1};
    int c1[] = {1, 1};
    int *mat2[] = {c0, c1};
    int d0[] = {1, 0};
    int d1[] = {0, 1};
    int *tgt2[] = {d0, d1};
    CHECK(!findRotation(mat2, 2, cols, tgt2, 2, cols));

    int e0[] = {0, 0, 0};
    int e1[] = {0, 1, 0};
    int e2[] = {1, 1, 1};
    int *mat3[] = {e0, e1, e2};
    int f0[] = {1, 1, 1};
    int f1[] = {0, 1, 0};
    int f2[] = {0, 0, 0};
    int *tgt3[] = {f0, f1, f2};
    int cols3[] = {3, 3, 3};
    CHECK(findRotation(mat3, 3, cols3, tgt3, 3, cols3));

    puts("1886. Determine Whether Matrix Can Be Obtained By Rotation: OK");
    return 0;
}