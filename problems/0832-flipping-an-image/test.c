#include <stdbool.h>
#include "test_util.h"

int **flipAndInvertImage(int **image, int imageSize, int *imageColSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r0[3] = {1, 1, 0};
    int r1[3] = {1, 0, 1};
    int r2[3] = {0, 0, 0};
    int *img[3] = {r0, r1, r2};
    int cs[3] = {3, 3, 3};
    int rs = 0;
    int *rcs = 0;
    int **out = flipAndInvertImage(img, 3, cs, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(rcs[0], 3);
    int e[3][3] = {{1, 0, 0}, {0, 1, 0}, {1, 1, 1}};
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            CHECK_EQ_INT(out[i][j], e[i][j]);

    int q0[4] = {1, 1, 0, 0};
    int q1[4] = {1, 0, 0, 1};
    int q2[4] = {0, 1, 1, 1};
    int q3[4] = {1, 0, 1, 0};
    int *img2[4] = {q0, q1, q2, q3};
    int cs2[4] = {4, 4, 4, 4};
    int rs2 = 0;
    int *rcs2 = 0;
    int **out2 = flipAndInvertImage(img2, 4, cs2, &rs2, &rcs2);
    int e2[4][4] = {{1, 1, 0, 0}, {0, 1, 1, 0}, {0, 0, 0, 1}, {1, 0, 1, 0}};
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 4; j++)
            CHECK_EQ_INT(out2[i][j], e2[i][j]);

    puts("832. Flipping an Image: OK");
    return 0;
}