#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumSum(int num);

int main(void)
{
    CHECK_EQ_INT(minimumSum(2932), 52);
    CHECK_EQ_INT(minimumSum(4009), 13);
    CHECK_EQ_INT(minimumSum(1234), 37);
    CHECK_EQ_INT(minimumSum(9999), 198);
    CHECK_EQ_INT(minimumSum(1000), 1);
    CHECK_EQ_INT(minimumSum(1001), 2);

    puts("2160. Minimum Sum of Four Digit Number After Splitting Digits: OK");
    return 0;
}
