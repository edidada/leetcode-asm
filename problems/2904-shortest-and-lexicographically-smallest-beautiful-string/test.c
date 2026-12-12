#include "test_util.h"

char *shortestBeautifulSubstring(char *s, int k);

int main(void)
{
    char s1[] = "100011001";
    CHECK_STR_EQ(shortestBeautifulSubstring(s1, 3), "11001");

    char s2[] = "1011";
    CHECK_STR_EQ(shortestBeautifulSubstring(s2, 2), "11");

    char s3[] = "000";
    CHECK_STR_EQ(shortestBeautifulSubstring(s3, 1), "");

    char s4[] = "1101011";
    CHECK_STR_EQ(shortestBeautifulSubstring(s4, 2), "11");

    char s5[] = "0011";
    CHECK_STR_EQ(shortestBeautifulSubstring(s5, 2), "11");

    puts("2904. Shortest and Lexicographically Smallest Beautiful String: OK");
    return 0;
}
