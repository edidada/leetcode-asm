#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *a1[] = {"ab", "c"};
    char *b1[] = {"a", "bc"};
    CHECK(arrayStringsAreEqual(a1, 2, b1, 2));

    char *a2[] = {"a", "cb"};
    char *b2[] = {"ab", "c"};
    CHECK(!arrayStringsAreEqual(a2, 2, b2, 2));

    char *a3[] = {"abc", "d", "defg"};
    char *b3[] = {"abcddefg"};
    CHECK(arrayStringsAreEqual(a3, 3, b3, 1));

    char *a4[] = {"a"};
    char *b4[] = {"b"};
    CHECK(!arrayStringsAreEqual(a4, 1, b4, 1));

    char *a5[] = {""};
    char *b5[] = {""};
    CHECK(arrayStringsAreEqual(a5, 1, b5, 1));

    puts("1662. Check If Two String Arrays are Equivalent: OK");
    return 0;
}
