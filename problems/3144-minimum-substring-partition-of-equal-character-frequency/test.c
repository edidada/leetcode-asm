#include "test_util.h"

int minimumSubstringsInPartition(char *s);

int main(void)
{
    char a1[] = "fabccddg";
    CHECK_EQ_INT(minimumSubstringsInPartition(a1), 3);

    char a2[] = "abababaccddb";
    CHECK_EQ_INT(minimumSubstringsInPartition(a2), 2);

    char a3[] = "a";
    CHECK_EQ_INT(minimumSubstringsInPartition(a3), 1);

    char a4[] = "aaaa";
    CHECK_EQ_INT(minimumSubstringsInPartition(a4), 1);

    char a5[] = "abc";
    CHECK_EQ_INT(minimumSubstringsInPartition(a5), 1);

    char a6[] = "aab";
    CHECK_EQ_INT(minimumSubstringsInPartition(a6), 2);

    puts("3144. Minimum Substring Partition of Equal Character Frequency: OK");
    return 0;
}
