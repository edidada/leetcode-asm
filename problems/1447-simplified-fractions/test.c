#include <stdbool.h>
#include "test_util.h"

char **simplifiedFractions(int n, int *returnSize);

int main(void)
{
    int rs = 0;
    char **r = simplifiedFractions(2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(r[0], "1/2");

    int rs2 = 0;
    char **r2 = simplifiedFractions(3, &rs2);
    CHECK_EQ_INT(rs2, 3);
    CHECK_STR_EQ(r2[0], "1/2");
    CHECK_STR_EQ(r2[1], "1/3");
    CHECK_STR_EQ(r2[2], "2/3");

    int rs3 = 0;
    char **r3 = simplifiedFractions(4, &rs3);
    CHECK_EQ_INT(rs3, 5);
    CHECK_STR_EQ(r3[0], "1/2");
    CHECK_STR_EQ(r3[1], "1/3");
    CHECK_STR_EQ(r3[2], "2/3");
    CHECK_STR_EQ(r3[3], "1/4");
    CHECK_STR_EQ(r3[4], "3/4");

    int rs4 = 0;
    char **r4 = simplifiedFractions(1, &rs4);
    CHECK_EQ_INT(rs4, 0);
    (void)r4;

    int rs5 = 0;
    char **r5 = simplifiedFractions(6, &rs5);
    CHECK_EQ_INT(rs5, 11);
    (void)r5;

    puts("1447. Simplified Fractions: OK");
    return 0;
}