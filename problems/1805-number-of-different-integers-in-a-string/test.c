#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numDifferentIntegers(char *word);

int main(void)
{
    char w1[] = "a123bc34d8ef34";
    CHECK_EQ_INT(numDifferentIntegers(w1), 3);

    char w2[] = "leet1234code234";
    CHECK_EQ_INT(numDifferentIntegers(w2), 2);

    char w3[] = "a1b01c001";
    CHECK_EQ_INT(numDifferentIntegers(w3), 1);

    char w4[] = "0a0";
    CHECK_EQ_INT(numDifferentIntegers(w4), 1);

    char w5[] = "abc";
    CHECK_EQ_INT(numDifferentIntegers(w5), 0);

    char w6[] = "a000000000000000000000000001";
    CHECK_EQ_INT(numDifferentIntegers(w6), 1);

    puts("1805. Number of Different Integers in a String: OK");
    return 0;
}
