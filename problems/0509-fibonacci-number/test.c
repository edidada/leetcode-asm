#include "test_util.h"

int fib(int n);

int main(void)
{
    CHECK_EQ_INT(fib(0), 0);
    CHECK_EQ_INT(fib(1), 1);
    CHECK_EQ_INT(fib(2), 1);
    CHECK_EQ_INT(fib(3), 2);
    CHECK_EQ_INT(fib(4), 3);
    CHECK_EQ_INT(fib(10), 55);
    CHECK_EQ_INT(fib(20), 6765);
    CHECK_EQ_INT(fib(30), 832040);

    puts("509. Fibonacci Number: OK");
    return 0;
}