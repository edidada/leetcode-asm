#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(char *word1, char *word2);

int main(void)
{
    char a1[] = "abcdf";
    char b1[] = "dacbe";
    CHECK_EQ_INT(minOperations(a1, b1), 4);

    char a2[] = "abceded";
    char b2[] = "baecfef";
    CHECK_EQ_INT(minOperations(a2, b2), 4);

    char a3[] = "abcdef";
    char b3[] = "fedabc";
    CHECK_EQ_INT(minOperations(a3, b3), 2);

    char a4[] = "a";
    char b4[] = "a";
    CHECK_EQ_INT(minOperations(a4, b4), 0);

    char a5[] = "a";
    char b5[] = "b";
    CHECK_EQ_INT(minOperations(a5, b5), 1);

    char a6[] = "ab";
    char b6[] = "ba";
    CHECK_EQ_INT(minOperations(a6, b6), 1);

    char a7[] = "abc";
    char b7[] = "abc";
    CHECK_EQ_INT(minOperations(a7, b7), 0);

    puts("3579. Minimum Steps to Convert String with Operations: OK");
    return 0;
}
