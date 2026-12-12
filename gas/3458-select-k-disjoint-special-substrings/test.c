#include "test_util.h"
#include <stdbool.h>

bool maxSubstringLength(char *s, int k);

int main(void)
{
    char a1[] = "abcdbaefab";
    CHECK(maxSubstringLength(a1, 2) == 1);

    char a2[] = "cdefdc";
    CHECK(maxSubstringLength(a2, 3) == 0);

    char a3[] = "abacaba";
    CHECK(maxSubstringLength(a3, 2) == 0);

    char a4[] = "a";
    CHECK(maxSubstringLength(a4, 1) == 0);

    puts("3458. Select K Disjoint Special Substrings: OK");
    return 0;
}
