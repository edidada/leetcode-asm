#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int largestInteger(int num);

int main(void)
{
    CHECK_EQ_INT(largestInteger(1234), 3412);
    CHECK_EQ_INT(largestInteger(65875), 87655);
    CHECK_EQ_INT(largestInteger(247), 427);
    CHECK_EQ_INT(largestInteger(1000), 1000);
    CHECK_EQ_INT(largestInteger(9), 9);
    CHECK_EQ_INT(largestInteger(10), 10);
    CHECK_EQ_INT(largestInteger(5234), 5432);

    puts("2231. Largest Number After Digit Swaps by Parity: OK");
    return 0;
}
