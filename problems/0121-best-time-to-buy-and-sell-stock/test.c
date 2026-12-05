#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {7, 1, 5, 3, 6, 4};
    CHECK_EQ_INT(maxProfit(a1, 6), 5);

    int a2[] = {7, 6, 4, 3, 1};
    CHECK_EQ_INT(maxProfit(a2, 5), 0);

    int a3[] = {1};
    CHECK_EQ_INT(maxProfit(a3, 1), 0);

    int a4[] = {2, 4, 1};
    CHECK_EQ_INT(maxProfit(a4, 3), 2);

    int a5[] = {3, 3, 5, 0, 0, 3, 1, 4};
    CHECK_EQ_INT(maxProfit(a5, 8), 4);

    CHECK_EQ_INT(maxProfit(a5, 0), 0);

    puts("121. Best Time to Buy and Sell Stock: OK");
    return 0;
}
