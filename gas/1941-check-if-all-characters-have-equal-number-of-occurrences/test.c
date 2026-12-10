#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool areOccurrencesEqual(char *s);

int main(void)
{
    char s1[] = "abacbc";
    CHECK(areOccurrencesEqual(s1) == true);

    char s2[] = "aaabb";
    CHECK(areOccurrencesEqual(s2) == false);

    char s3[] = "a";
    CHECK(areOccurrencesEqual(s3) == true);

    char s4[] = "abcabc";
    CHECK(areOccurrencesEqual(s4) == true);

    char s5[] = "zz";
    CHECK(areOccurrencesEqual(s5) == true);

    char s6[] = "aabbccd";
    CHECK(areOccurrencesEqual(s6) == false);

    puts("1941. Check if All Characters Have Equal Number of Occurrences: OK");
    return 0;
}
