#include "test_util.h"

int numSquares(int n);

int main(void)
{
    CHECK_EQ_INT(numSquares(12), 3);
    CHECK_EQ_INT(numSquares(13), 2);
    CHECK_EQ_INT(numSquares(1), 1);
    CHECK_EQ_INT(numSquares(2), 2);
    CHECK_EQ_INT(numSquares(4), 1);
    CHECK_EQ_INT(numSquares(7), 4);

    puts("279. Perfect Squares: OK");
    return 0;
}
