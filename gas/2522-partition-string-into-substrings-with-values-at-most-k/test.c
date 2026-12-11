#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumPartition(char *s, int k);

int main(void)
{
    char s1[] = "165462";
    CHECK_EQ_INT(minimumPartition(s1, 60), 4);

    char s2[] = "238182";
    CHECK_EQ_INT(minimumPartition(s2, 5), -1);

    char s3[] = "1234";
    CHECK_EQ_INT(minimumPartition(s3, 4), 4);

    char s4[] = "5";
    CHECK_EQ_INT(minimumPartition(s4, 5), 1);

    char s5[] = "10";
    CHECK_EQ_INT(minimumPartition(s5, 10), 1);

    char s6[] = "100";
    CHECK_EQ_INT(minimumPartition(s6, 10), 2);

    char s7[] = "999";
    CHECK_EQ_INT(minimumPartition(s7, 1000), 1);

    char s8[] = "999";
    CHECK_EQ_INT(minimumPartition(s8, 100), 2);

    puts("2522. Partition String Into Substrings With Values at Most K: OK");
    return 0;
}
