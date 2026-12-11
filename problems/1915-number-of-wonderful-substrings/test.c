#include "test_util.h"

long long wonderfulSubstrings(char *word);

int main(void)
{
    char a[] = "aba";
    CHECK_EQ_INT(wonderfulSubstrings(a), 4);
    char b[] = "aabb";
    CHECK_EQ_INT(wonderfulSubstrings(b), 9);
    char c[] = "he";
    CHECK_EQ_INT(wonderfulSubstrings(c), 2);
    char d[] = "abcdefghij";
    CHECK_EQ_INT(wonderfulSubstrings(d), 10);
    puts("1915. Number of Wonderful Substrings: OK");
    return 0;
}
