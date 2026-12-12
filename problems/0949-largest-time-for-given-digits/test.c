#include "test_util.h"

char *largestTimeFromDigits(int *arr, int arrSize);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK_STR_EQ(largestTimeFromDigits(a, 4), "23:41");
    int b[] = {5, 5, 5, 5};
    CHECK_STR_EQ(largestTimeFromDigits(b, 4), "");
    int c[] = {0, 0, 0, 0};
    CHECK_STR_EQ(largestTimeFromDigits(c, 4), "00:00");
    int e[] = {0, 0, 1, 0};
    CHECK_STR_EQ(largestTimeFromDigits(e, 4), "10:00");
    puts("949. Largest Time for Given Digits: OK");
    return 0;
}