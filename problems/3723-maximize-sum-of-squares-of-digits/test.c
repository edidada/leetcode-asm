#include "test_util.h"

char *maxSumOfSquares(int num, int sum);

int main(void)
{
    CHECK_STR_EQ(maxSumOfSquares(2, 3), "30");
    CHECK_STR_EQ(maxSumOfSquares(2, 17), "98");
    CHECK_STR_EQ(maxSumOfSquares(1, 10), "");
    CHECK_STR_EQ(maxSumOfSquares(1, 9), "9");
    CHECK_STR_EQ(maxSumOfSquares(3, 1), "100");

    puts("3723. Maximize Sum of Squares of Digits: OK");
    return 0;
}
