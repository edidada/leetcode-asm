#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int tribonacci(int n);

int main(void)
{
    CHECK_EQ_INT(tribonacci(0), 0);
    CHECK_EQ_INT(tribonacci(1), 1);
    CHECK_EQ_INT(tribonacci(2), 1);
    CHECK_EQ_INT(tribonacci(3), 2);
    CHECK_EQ_INT(tribonacci(4), 4);
    CHECK_EQ_INT(tribonacci(5), 7);
    CHECK_EQ_INT(tribonacci(10), 149);
    CHECK_EQ_INT(tribonacci(20), 35890);
    CHECK_EQ_INT(tribonacci(25), 1389537);
    CHECK_EQ_INT(tribonacci(37), 2082876103);

    puts("1137. N-th Tribonacci Number: OK");
    return 0;
}
