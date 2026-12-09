#include <stdbool.h>
#include "test_util.h"

char **createGrid(int m, int n, int *returnSize);

int main(void)
{
    int rs = 0;
    char **g = createGrid(3, 4, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_STR_EQ(g[0], "...#");
    CHECK_STR_EQ(g[1], "##..");
    CHECK_STR_EQ(g[2], "###.");

    rs = 0;
    char **g2 = createGrid(1, 5, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(g2[0], ".....");

    rs = 0;
    char **g3 = createGrid(4, 1, &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK_STR_EQ(g3[0], ".");
    CHECK_STR_EQ(g3[3], ".");

    rs = 0;
    char **g4 = createGrid(1, 1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(g4[0], ".");

    puts("3963. Create Grid With Exactly One Path: OK");
    return 0;
}