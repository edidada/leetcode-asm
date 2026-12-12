#include <stdbool.h>
#include "test_util.h"

int calculateScore(int a, int b);

int main(void)
{
    CHECK_EQ_INT(calculateScore(14, 6), 6);
    CHECK_EQ_INT(calculateScore(1, 8), 1);
    CHECK_EQ_INT(calculateScore(3, 7), 1);
    CHECK_EQ_INT(calculateScore(7, 3), 6);
    CHECK_EQ_INT(calculateScore(5, 5), 4);

    puts("4092. Binary Digit Score: OK");
    return 0;
}