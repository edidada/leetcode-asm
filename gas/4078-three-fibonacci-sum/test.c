#include <stdbool.h>
#include "test_util.h"

bool threeFibonacciSum(int n);

int main(void)
{
    CHECK_EQ_INT(threeFibonacciSum(16), 1);
    CHECK_EQ_INT(threeFibonacciSum(8), 0);
    CHECK_EQ_INT(threeFibonacciSum(2), 1);
    CHECK_EQ_INT(threeFibonacciSum(4), 1);   /* 1 + 1 + 2 */
    CHECK_EQ_INT(threeFibonacciSum(6), 1);   /* 1 + 2 + 3 */
    CHECK_EQ_INT(threeFibonacciSum(10), 1);   /* 2 + 3 + 5 */
    CHECK_EQ_INT(threeFibonacciSum(1), 0);

    puts("4078. Three Fibonacci Sum: OK");
    return 0;
}