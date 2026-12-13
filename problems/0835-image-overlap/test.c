#include "leetcode.h"
#include "test_util.h"

int largestOverlap(int **img1, int img1Size, int *img1ColSize,
                   int **img2, int img2Size, int *img2ColSize);

int main(void)
{
    int r1[] = {1, 1, 0}, r2[] = {0, 1, 0}, r3[] = {0, 1, 0};
    int *m1[] = {r1, r2, r3};
    int s1[] = {3, 3, 3};
    int q1[] = {0, 0, 0}, q2[] = {0, 1, 1}, q3[] = {0, 0, 1};
    int *m2[] = {q1, q2, q3};
    int s2[] = {3, 3, 3};
    CHECK_EQ_INT(largestOverlap(m1, 3, s1, m2, 3, s2), 3);

    int t1[] = {1};
    int *n1[] = {t1};
    int u1[] = {1};
    int *n2[] = {u1};
    int one[] = {1};
    CHECK_EQ_INT(largestOverlap(n1, 1, one, n2, 1, one), 1);

    int z1[] = {0, 0}, z2[] = {0, 0};
    int *m3[] = {z1, z2};
    int s3[] = {2, 2};
    int w1[] = {1, 0}, w2[] = {0, 1};
    int *m4[] = {w1, w2};
    int s4[] = {2, 2};
    CHECK_EQ_INT(largestOverlap(m3, 2, s3, m4, 2, s4), 0);

    puts("835. Image Overlap: OK");
    return 0;
}