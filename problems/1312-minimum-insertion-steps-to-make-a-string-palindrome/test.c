#include "test_util.h"

int minInsertions(char *s);

int main(void)
{
    char a[] = "zzazz";
    CHECK_EQ_INT(minInsertions(a), 0);
    char b[] = "mbadm";
    CHECK_EQ_INT(minInsertions(b), 2);
    char c[] = "leetcode";
    CHECK_EQ_INT(minInsertions(c), 5);
    char d[] = "g";
    CHECK_EQ_INT(minInsertions(d), 0);
    puts("1312. Minimum Insertion Steps to Make a String Palindrome: OK");
    return 0;
}