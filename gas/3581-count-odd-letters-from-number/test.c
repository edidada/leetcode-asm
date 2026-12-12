#include "test_util.h"

int countOddLetters(int n);

int main(void)
{
    CHECK_EQ_INT(countOddLetters(41), 5);
    CHECK_EQ_INT(countOddLetters(20), 5);
    CHECK_EQ_INT(countOddLetters(1), 3);
    CHECK_EQ_INT(countOddLetters(10), 3);
    CHECK_EQ_INT(countOddLetters(1000000000), 3);

    puts("3581. Count Odd Letters from Number: OK");
    return 0;
}
