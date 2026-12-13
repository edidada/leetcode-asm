#include "leetcode.h"
#include "test_util.h"

int **floodFill(int **image, int imageSize, int *imageColSize, int sr, int sc,
                int color, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r0[] = {1, 1, 1};
    int r1[] = {1, 1, 0};
    int r2[] = {1, 0, 1};
    int *image[] = {r0, r1, r2};
    int cols[] = {3, 3, 3};
    int rs = 0;
    int *rcs = NULL;

    int **out = floodFill(image, 3, cols, 1, 1, 2, &rs, &rcs);
    CHECK(out == image);
    CHECK_EQ_INT(rs, 3);
    CHECK(rcs == cols);
    CHECK_EQ_INT(r0[0], 2);
    CHECK_EQ_INT(r0[2], 2);
    CHECK_EQ_INT(r1[0], 2);
    CHECK_EQ_INT(r1[1], 2);
    CHECK_EQ_INT(r1[2], 0);
    CHECK_EQ_INT(r2[0], 2);
    CHECK_EQ_INT(r2[1], 0);
    CHECK_EQ_INT(r2[2], 1);

    int q0[] = {0, 0, 0};
    int q1[] = {0, 1, 1};
    int *image2[] = {q0, q1};
    int cols2[] = {3, 3};
    int rs2 = 0;
    int *rcs2 = NULL;
    floodFill(image2, 2, cols2, 1, 1, 5, &rs2, &rcs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK_EQ_INT(q0[0], 0);
    CHECK_EQ_INT(q1[1], 5);
    CHECK_EQ_INT(q1[2], 5);

    int t[] = {7};
    int *image3[] = {t};
    int cols3[] = {1};
    int rs3 = 0;
    int *rcs3 = NULL;
    floodFill(image3, 1, cols3, 0, 0, 7, &rs3, &rcs3);
    CHECK_EQ_INT(rs3, 1);
    CHECK_EQ_INT(t[0], 7);

    puts("733. Flood Fill: OK");
    return 0;
}
