#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char j1[] = "aA";
    char s1[] = "aAAbbbb";
    CHECK_EQ_INT(numJewelsInStones(j1, s1), 3);

    char j2[] = "z";
    char s2[] = "ZZ";
    CHECK_EQ_INT(numJewelsInStones(j2, s2), 0);

    char j3[] = "abc";
    char s3[] = "abcdef";
    CHECK_EQ_INT(numJewelsInStones(j3, s3), 3);

    char j4[] = "";
    char s4[] = "abc";
    CHECK_EQ_INT(numJewelsInStones(j4, s4), 0);

    puts("771. Jewels and Stones: OK");
    return 0;
}
