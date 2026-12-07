#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *removeStars(char *s);

int main(void)
{
    char a1[] = "leet**cod*e";
    CHECK_STR_EQ(removeStars(a1), "lecoe");

    char a2[] = "erase*****";
    CHECK_STR_EQ(removeStars(a2), "");

    char a3[] = "a*b*c*";
    CHECK_STR_EQ(removeStars(a3), "");

    char a4[] = "abc";
    CHECK_STR_EQ(removeStars(a4), "abc");

    char a5[] = "z*";
    CHECK_STR_EQ(removeStars(a5), "");

    char a6[] = "ab**c";
    CHECK_STR_EQ(removeStars(a6), "c");

    puts("2390. Removing Stars From a String: OK");
    return 0;
}
