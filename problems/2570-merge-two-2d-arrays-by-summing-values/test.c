#include <stdbool.h>
#include "test_util.h"

int **mergeArrays(int **nums1, int nums1Size, int *nums1ColSize,
                  int **nums2, int nums2Size, int *nums2ColSize,
                  int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a0[2] = {1, 2};
    int a1[2] = {2, 3};
    int a2[2] = {4, 5};
    int *n1[3] = {a0, a1, a2};
    int c1[3] = {2, 2, 2};
    int b0[2] = {1, 4};
    int b1[2] = {3, 2};
    int b2[2] = {4, 1};
    int *n2[3] = {b0, b1, b2};
    int c2[3] = {2, 2, 2};
    int rs = 0;
    int *rcs = 0;
    int **out = mergeArrays(n1, 3, c1, n2, 3, c2, &rs, &rcs);
    CHECK_EQ_INT(rs, 4);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_EQ_INT(out[0][0], 1); CHECK_EQ_INT(out[0][1], 6);
    CHECK_EQ_INT(out[1][0], 2); CHECK_EQ_INT(out[1][1], 3);
    CHECK_EQ_INT(out[2][0], 3); CHECK_EQ_INT(out[2][1], 2);
    CHECK_EQ_INT(out[3][0], 4); CHECK_EQ_INT(out[3][1], 6);

    int d0[2] = {1, 5};
    int *o1[1] = {d0};
    int cd[1] = {2};
    int e0[2] = {2, 7};
    int e1[2] = {3, 8};
    int *o2[2] = {e0, e1};
    int ce[2] = {2, 2};
    int rs2 = 0;
    int *rcs2 = 0;
    int **out2 = mergeArrays(o1, 1, cd, o2, 2, ce, &rs2, &rcs2);
    CHECK_EQ_INT(rs2, 3);
    CHECK_EQ_INT(out2[2][0], 3);
    CHECK_EQ_INT(out2[2][1], 8);

    puts("2570. Merge Two 2D Arrays by Summing Values: OK");
    return 0;
}