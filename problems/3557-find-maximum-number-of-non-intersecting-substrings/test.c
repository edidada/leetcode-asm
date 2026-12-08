#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSubstrings(char *word);

int main(void)
{
    char w1[] = "abcdeafdef";
    CHECK_EQ_INT(maxSubstrings(w1), 2);

    char w2[] = "abcdea";
    CHECK_EQ_INT(maxSubstrings(w2), 1);

    char w3[] = "abcde";
    CHECK_EQ_INT(maxSubstrings(w3), 0);

    char w4[] = "aaaa";
    CHECK_EQ_INT(maxSubstrings(w4), 1);

    char w5[] = "aaaabbbb";
    CHECK_EQ_INT(maxSubstrings(w5), 2);

    char w6[] = "abcdefabcdef";
    CHECK_EQ_INT(maxSubstrings(w6), 1);

    puts("3557. Find Maximum Number of Non-Intersecting Substrings: OK");
    return 0;
}
