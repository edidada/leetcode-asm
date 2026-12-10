#include "test_util.h"

int clumsy(int n);

int main(void)
{
    CHECK_EQ_INT(clumsy(1), 1);
    CHECK_EQ_INT(clumsy(2), 2);
    CHECK_EQ_INT(clumsy(3), 6);
    CHECK_EQ_INT(clumsy(4), 7);
    CHECK_EQ_INT(clumsy(10), 12);
    CHECK_EQ_INT(clumsy(5), 7);
    puts("1006. Clumsy Factorial: OK");
    return 0;
}