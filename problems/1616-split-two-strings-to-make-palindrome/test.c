#include <stdbool.h>
#include "test_util.h"

bool checkPalindromeFormation(char *a, char *b);

int main(void)
{
    char a1[] = "x", b1[] = "y";
    CHECK(checkPalindromeFormation(a1, b1));
    char a2[] = "xbdef", b2[] = "xecab";
    CHECK(!checkPalindromeFormation(a2, b2));
    char a3[] = "ulacfd", b3[] = "jizalu";
    CHECK(checkPalindromeFormation(a3, b3));
    char a4[] = "abda", b4[] = "acba";
    CHECK(checkPalindromeFormation(a4, b4));
    puts("1616. Split Two Strings to Make Palindrome: OK");
    return 0;
}

