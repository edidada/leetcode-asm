#include "test_util.h"

char *clearStars(char *s);

int main(void)
{
    char a1[] = "aaba*";
    CHECK_STR_EQ(clearStars(a1), "aab");

    char a2[] = "abc***";
    CHECK_STR_EQ(clearStars(a2), "");

    char a3[] = "de*";
    CHECK_STR_EQ(clearStars(a3), "e");

    char a4[] = "a*";
    CHECK_STR_EQ(clearStars(a4), "");

    char a5[] = "zab*";
    CHECK_STR_EQ(clearStars(a5), "zb");

    puts("3170. Lexicographically Minimum String After Removing Stars: OK");
    return 0;
}
