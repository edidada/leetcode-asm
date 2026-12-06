#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numOfStrings(char **patterns, int patternsSize, char *word);

int main(void)
{
    char *p1[] = {"a", "abc", "bc", "d"};
    char w1[] = "abc";
    CHECK_EQ_INT(numOfStrings(p1, 4, w1), 3);

    char *p2[] = {"a", "b", "c"};
    char w2[] = "aaaaabbbbb";
    CHECK_EQ_INT(numOfStrings(p2, 3, w2), 2);

    char *p3[] = {"a", "a", "a"};
    char w3[] = "ab";
    CHECK_EQ_INT(numOfStrings(p3, 3, w3), 3);

    char *p4[] = {"abc", "def"};
    char w4[] = "xyz";
    CHECK_EQ_INT(numOfStrings(p4, 2, w4), 0);

    puts("1967. Number of Strings That Appear as Substrings in Word: OK");
    return 0;
}
