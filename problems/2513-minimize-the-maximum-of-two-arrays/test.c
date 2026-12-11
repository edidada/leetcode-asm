#include "test_util.h"

int minimizeSet(int divisor1, int divisor2, int uniqueCnt1, int uniqueCnt2);

int main(void)
{
    CHECK_EQ_INT(minimizeSet(2, 7, 1, 3), 4);
    CHECK_EQ_INT(minimizeSet(3, 5, 2, 1), 3);
    CHECK_EQ_INT(minimizeSet(2, 4, 8, 2), 15);

    puts("2513. Minimize the Maximum of Two Arrays: OK");
    return 0;
}
