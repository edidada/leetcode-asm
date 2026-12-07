#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int appendCharacters(char *s, char *t);

int main(void)
{
    char s1[] = "coaching";
    char t1[] = "coding";
    CHECK_EQ_INT(appendCharacters(s1, t1), 4);

    char s2[] = "abcde";
    char t2[] = "a";
    CHECK_EQ_INT(appendCharacters(s2, t2), 0);

    char s3[] = "z";
    char t3[] = "abcde";
    CHECK_EQ_INT(appendCharacters(s3, t3), 5);

    char s4[] = "";
    char t4[] = "";
    CHECK_EQ_INT(appendCharacters(s4, t4), 0);

    char s5[] = "abcabc";
    char t5[] = "abcabc";
    CHECK_EQ_INT(appendCharacters(s5, t5), 0);

    char s6[] = "vrykt";
    char t6[] = "rkge";
    CHECK_EQ_INT(appendCharacters(s6, t6), 2);

    puts("2486. Append Characters to String to Make Subsequence: OK");
    return 0;
}
