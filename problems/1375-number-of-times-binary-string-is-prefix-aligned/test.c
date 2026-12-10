#include "test_util.h"

int numTimesAllBlue(int *flips, int flipsSize);

int main(void)
{
    int a[] = {3, 2, 4, 1, 5};
    CHECK_EQ_INT(numTimesAllBlue(a, 5), 2);
    int b[] = {4, 1, 2, 3};
    CHECK_EQ_INT(numTimesAllBlue(b, 4), 1);
    int c[] = {2, 1, 3, 5, 4};
    CHECK_EQ_INT(numTimesAllBlue(c, 5), 3);
    int d[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(numTimesAllBlue(d, 5), 5);
    puts("1375. Number of Times Binary String Is Prefix-Aligned: OK");
    return 0;
}