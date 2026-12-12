#include "test_util.h"

char *removeDuplicates(char *s, int k);

int main(void)
{
    char a[] = "abcd";
    CHECK_STR_EQ(removeDuplicates(a, 2), "abcd");

    char b[] = "deeedbbcccbdaa";
    CHECK_STR_EQ(removeDuplicates(b, 3), "aa");

    char c[] = "pbbcggttciiippooaais";
    CHECK_STR_EQ(removeDuplicates(c, 2), "ps");

    char e[] = "aaa";
    CHECK_STR_EQ(removeDuplicates(e, 1), "");

    char f[] = "aabbbaac";
    CHECK_STR_EQ(removeDuplicates(f, 4), "aabbbaac");
    puts("1209. Remove All Adjacent Duplicates in String II: OK");
    return 0;
}