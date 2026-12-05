#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumPushes(char *word);

int main(void)
{
    char w1[] = "abcde";
    CHECK_EQ_INT(minimumPushes(w1), 5);

    char w2[] = "xyzxyzxyzxyz";
    CHECK_EQ_INT(minimumPushes(w2), 12);

    char w3[] = "aabbccddeeffgghhiiiiii";
    CHECK_EQ_INT(minimumPushes(w3), 24);

    char w4[] = "a";
    CHECK_EQ_INT(minimumPushes(w4), 1);

    char w5[] = "abcdefghi";
    CHECK_EQ_INT(minimumPushes(w5), 10);

    char w6[] = "abcdefghij";
    CHECK_EQ_INT(minimumPushes(w6), 12);

    char w7[] = "aaaa";
    CHECK_EQ_INT(minimumPushes(w7), 4);

    puts("3014. Minimum Number of Pushes to Type Word I: OK");
    return 0;
}
