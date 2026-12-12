#include "test_util.h"

char **rotateTheBox(char **box, int boxSize, int *boxColSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    char r1[1][3] = {{'#', '.', '#'}};
    char *b1[1] = {r1[0]};
    int c1 = 3, rs = 0;
    int *rcs = 0;
    char **o = rotateTheBox(b1, 1, &c1, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(rcs[0], 1);
    CHECK_STR_EQ(o[0], "#");
    CHECK_STR_EQ(o[1], ".");
    CHECK_STR_EQ(o[2], "#");

    char r2[2][3] = {{'#', '.', '*'}, {'#', '#', '.'}};
    char *b2[2] = {r2[0], r2[1]};
    int c2 = 3;
    o = rotateTheBox(b2, 2, &c2, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_STR_EQ(o[0], "##");
    CHECK_STR_EQ(o[1], "#.");
    CHECK_STR_EQ(o[2], ".*");
    puts("1861. Rotating the Box: OK");
    return 0;
}
