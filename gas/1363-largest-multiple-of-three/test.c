#include "test_util.h"

char *largestMultipleOfThree(int *digits, int digitsSize);

int main(void)
{
    int a[] = {8, 1, 9};
    CHECK_STR_EQ(largestMultipleOfThree(a, 3), "981");

    int b[] = {8, 6, 7, 1, 0};
    CHECK_STR_EQ(largestMultipleOfThree(b, 5), "8760");

    int c[] = {1};
    CHECK_STR_EQ(largestMultipleOfThree(c, 1), "");

    int d[] = {0, 0, 0};
    CHECK_STR_EQ(largestMultipleOfThree(d, 3), "0");

    int e[] = {1, 1, 1};
    CHECK_STR_EQ(largestMultipleOfThree(e, 3), "111");

    int f[] = {2, 2, 2};
    CHECK_STR_EQ(largestMultipleOfThree(f, 3), "222");

    int g[] = {9, 8, 6, 8, 6};
    CHECK_STR_EQ(largestMultipleOfThree(g, 5), "966");
    puts("1363. Largest Multiple of Three: OK");
    return 0;
}