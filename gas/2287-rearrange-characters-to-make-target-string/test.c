#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int rearrangeCharacters(char *s, char *target);

int main(void)
{
    char s1[] = "ilovecodingonleetcode";
    char t1[] = "code";
    CHECK_EQ_INT(rearrangeCharacters(s1, t1), 2);

    char s2[] = "abcba";
    char t2[] = "abc";
    CHECK_EQ_INT(rearrangeCharacters(s2, t2), 1);

    char s3[] = "abbaccaddaeea";
    char t3[] = "aaaaa";
    CHECK_EQ_INT(rearrangeCharacters(s3, t3), 1);

    char s4[] = "abc";
    char t4[] = "abcd";
    CHECK_EQ_INT(rearrangeCharacters(s4, t4), 0);

    char s5[] = "aaaa";
    char t5[] = "a";
    CHECK_EQ_INT(rearrangeCharacters(s5, t5), 4);

    puts("2287. Rearrange Characters to Make Target String: OK");
    return 0;
}
