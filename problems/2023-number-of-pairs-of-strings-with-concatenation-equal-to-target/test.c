#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numOfPairs(char **nums, int numsSize, char *target);

int main(void)
{
    char *a1[] = {"777", "7", "77", "77"};
    CHECK_EQ_INT(numOfPairs(a1, 4, "7777"), 4);

    char *a2[] = {"123", "4", "12", "34"};
    CHECK_EQ_INT(numOfPairs(a2, 4, "1234"), 2);

    char *a3[] = {"1", "1", "1"};
    CHECK_EQ_INT(numOfPairs(a3, 3, "11"), 6);

    char *a4[] = {"1"};
    CHECK_EQ_INT(numOfPairs(a4, 1, "11"), 0);

    char *a5[] = {"12", "3", "45", "6"};
    CHECK_EQ_INT(numOfPairs(a5, 4, "12345"), 0);

    puts("2023. Number of Pairs of Strings With Concatenation Equal to Target: OK");
    return 0;
}
