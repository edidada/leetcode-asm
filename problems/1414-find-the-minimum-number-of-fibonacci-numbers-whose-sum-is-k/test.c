#include "test_util.h"

int findMinFibonacciNumbers(int k);

int main(void)
{
    CHECK_EQ_INT(findMinFibonacciNumbers(7), 2);
    CHECK_EQ_INT(findMinFibonacciNumbers(10), 2);
    CHECK_EQ_INT(findMinFibonacciNumbers(19), 3);
    CHECK_EQ_INT(findMinFibonacciNumbers(1), 1);
    CHECK_EQ_INT(findMinFibonacciNumbers(2), 1);
    CHECK_EQ_INT(findMinFibonacciNumbers(3), 1);
    CHECK_EQ_INT(findMinFibonacciNumbers(1000000000), 14);
    puts("1414. Find the Minimum Number of Fibonacci Numbers Whose Sum Is K: OK");
    return 0;
}
