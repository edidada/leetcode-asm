#include "leetcode.h"
#include "test_util.h"

int profitableSchemes(int n, int minProfit, int *group, int groupSize,
                      int *profit, int profitSize);

int main(void)
{
    int g1[] = {2, 2}, p1[] = {2, 3};
    CHECK_EQ_INT(profitableSchemes(5, 3, g1, 2, p1, 2), 2);

    int g2[] = {2, 3, 5}, p2[] = {6, 7, 8};
    CHECK_EQ_INT(profitableSchemes(10, 5, g2, 3, p2, 3), 7);

    int g3[] = {2, 2, 2}, p3[] = {2, 3, 4};
    CHECK_EQ_INT(profitableSchemes(5, 3, g3, 3, p3, 3), 5);

    int g4[] = {1}, p4[] = {0};
    CHECK_EQ_INT(profitableSchemes(1, 1, g4, 1, p4, 1), 0);

    puts("879. Profitable Schemes: OK");
    return 0;
}