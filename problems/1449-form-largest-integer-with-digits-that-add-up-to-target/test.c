#include "test_util.h"

char *largestNumber(int *cost, int costSize, int target);

int main(void)
{
    int c1[] = {4, 3, 2, 5, 6, 7, 2, 5, 5};
    CHECK_STR_EQ(largestNumber(c1, 9, 9), "7772");
    int c2[] = {7, 6, 5, 5, 5, 6, 8, 7, 8};
    CHECK_STR_EQ(largestNumber(c2, 9, 12), "85");
    int c3[] = {2, 4, 6, 2, 4, 6, 4, 4, 4};
    CHECK_STR_EQ(largestNumber(c3, 9, 5), "0");
    int c4[] = {6, 10, 15, 40, 40, 40, 40, 40, 40};
    CHECK_STR_EQ(largestNumber(c4, 9, 47), "32211");
    puts("1449. Form Largest Integer With Digits That Add up to Target: OK");
    return 0;
}
