#include <stdbool.h>
#include "test_util.h"

int maxCandies(int **status, int statusSize, int *candies, int candiesSize,
               int **keys, int keysSize, int *keysColSize,
               int **containedBoxes, int containedSize, int *containedColSize,
               int *initialBoxes, int initialSize);

int main(void)
{
    /* 例 1 */
    int s1[4] = {1, 0, 1, 0};
    int c1[4] = {7, 5, 4, 100};
    int k1a[1] = {1};
    int *kk1[4] = {NULL, NULL, k1a, NULL};
    int ks1[4] = {0, 0, 1, 0};
    int b1a[2] = {1, 2};
    int b1b[1] = {3};
    int *bb1[4] = {b1a, b1b, NULL, NULL};
    int bs1[4] = {2, 1, 0, 0};
    int i1[1] = {0};
    int *sp1[4] = {&s1[0], &s1[1], &s1[2], &s1[3]};
    CHECK_EQ_INT(maxCandies(sp1, 4, c1, 4, kk1, 4, ks1, bb1, 4, bs1, i1, 1), 16);

    /* 例 2：链式 containedBoxes */
    int s2[3] = {1, 1, 1};
    int c2[3] = {100, 1, 100};
    int *kk2[3] = {NULL, NULL, NULL};
    int ks2[3] = {0, 0, 0};
    int b2a[1] = {1};
    int b2b[1] = {2};
    int *bb2[3] = {b2a, b2b, NULL};
    int bs2[3] = {1, 1, 0};
    int i2[1] = {0};
    int *sp2[3] = {&s2[0], &s2[1], &s2[2]};
    CHECK_EQ_INT(maxCandies(sp2, 3, c2, 3, kk2, 3, ks2, bb2, 3, bs2, i2, 1), 201);

    /* 例 3：钥匙在拿不到的盒子里 */
    int s3[3] = {1, 0, 1};
    int c3[3] = {10, 20, 30};
    int k3a[1] = {1};
    int *kk3[3] = {NULL, NULL, k3a};
    int ks3[3] = {0, 0, 1};
    int *bb3[3] = {NULL, NULL, NULL};
    int bs3[3] = {0, 0, 0};
    int i3[1] = {0};
    int *sp3[3] = {&s3[0], &s3[1], &s3[2]};
    CHECK_EQ_INT(maxCandies(sp3, 3, c3, 3, kk3, 3, ks3, bb3, 3, bs3, i3, 1), 10);
    puts("1298. Maximum Candies You Can Get from Boxes: OK");
    return 0;
}