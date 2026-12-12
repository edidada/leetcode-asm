#include "test_util.h"

int minimumPossibleSum(int n, int target);

int main(void)
{
    CHECK_EQ_INT(minimumPossibleSum(2, 3), 4);
    CHECK_EQ_INT(minimumPossibleSum(3, 3), 8);
    CHECK_EQ_INT(minimumPossibleSum(1, 1), 1);

    puts("2834. Find the Minimum Possible Sum of a Beautiful Array: OK");
    return 0;
}
