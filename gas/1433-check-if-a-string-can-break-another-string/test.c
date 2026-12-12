#include <stdbool.h>
#include "test_util.h"

bool checkIfCanBreak(char *s1, char *s2);

int main(void)
{
    char a1[] = "abc", a2[] = "xya";
    CHECK(checkIfCanBreak(a1, a2));
    char b1[] = "abe", b2[] = "acd";
    CHECK(!checkIfCanBreak(b1, b2));
    char c1[] = "leetcodee", c2[] = "interview";
    CHECK(checkIfCanBreak(c1, c2));
    char d1[] = "abc", d2[] = "aaa";
    CHECK(checkIfCanBreak(d1, d2));
    char e1[] = "a", e2[] = "z";
    CHECK(checkIfCanBreak(e1, e2));
    puts("1433. Check If a String Can Break Another String: OK");
    return 0;
}
