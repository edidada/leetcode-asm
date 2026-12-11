#include "test_util.h"

int minimumSum(int n, int k);

int main(void)
{
    CHECK_EQ_INT(minimumSum(5, 4), 18);
    CHECK_EQ_INT(minimumSum(2, 6), 3);
    CHECK_EQ_INT(minimumSum(1, 1), 1);

    puts("2829. Determine the Minimum Sum of a k-avoiding Array: OK");
    return 0;
}
