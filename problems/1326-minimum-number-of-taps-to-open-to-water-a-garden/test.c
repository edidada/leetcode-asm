#include "test_util.h"

int minTaps(int n, int *ranges, int rangesSize);

int main(void)
{
    int a[] = {3, 4, 1, 1, 0, 0};
    CHECK_EQ_INT(minTaps(5, a, 6), 1);
    int b[] = {0, 0, 0, 0};
    CHECK_EQ_INT(minTaps(3, b, 4), -1);
    int c[] = {0, 5, 0, 3, 3, 3, 1, 4, 0, 4};
    CHECK_EQ_INT(minTaps(9, c, 10), 2);
    int d[] = {1, 2, 1, 0, 2, 1, 0, 1};
    CHECK_EQ_INT(minTaps(7, d, 8), 3);
    puts("1326. Minimum Number of Taps to Open to Water a Garden: OK");
    return 0;
}