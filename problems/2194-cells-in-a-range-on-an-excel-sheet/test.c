#include <stdbool.h>
#include "test_util.h"

char **cellsInRange(char *s, int *returnSize);

int main(void)
{
    int rs = 0;
    char **r = cellsInRange("K1:L2", &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK_STR_EQ(r[0], "K1");
    CHECK_STR_EQ(r[1], "K2");
    CHECK_STR_EQ(r[2], "L1");
    CHECK_STR_EQ(r[3], "L2");

    int rs2 = 0;
    char **r2 = cellsInRange("A1:F1", &rs2);
    CHECK_EQ_INT(rs2, 6);
    CHECK_STR_EQ(r2[0], "A1");
    CHECK_STR_EQ(r2[5], "F1");

    int rs3 = 0;
    char **r3 = cellsInRange("A10:B12", &rs3);
    CHECK_EQ_INT(rs3, 6);
    CHECK_STR_EQ(r3[0], "A10");
    CHECK_STR_EQ(r3[1], "A11");
    CHECK_STR_EQ(r3[2], "A12");
    CHECK_STR_EQ(r3[3], "B10");

    int rs4 = 0;
    char **r4 = cellsInRange("Z1:Z1", &rs4);
    CHECK_EQ_INT(rs4, 1);
    CHECK_STR_EQ(r4[0], "Z1");

    puts("2194. Cells in a Range on an Excel Sheet: OK");
    return 0;
}