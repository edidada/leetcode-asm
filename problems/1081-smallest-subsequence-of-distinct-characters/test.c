#include "test_util.h"

char *smallestSubsequence(char *s);

int main(void)
{
    char a[] = "bcabc";
    char *r = smallestSubsequence(a);
    CHECK_STR_EQ(r, "abc");
    free(r);
    char b[] = "cbacdcbc";
    char *r2 = smallestSubsequence(b);
    CHECK_STR_EQ(r2, "acdb");
    free(r2);
    char c[] = "cdadabcc";
    char *r3 = smallestSubsequence(c);
    CHECK_STR_EQ(r3, "adbc");
    free(r3);
    puts("1081. Smallest Subsequence of Distinct Characters: OK");
    return 0;
}