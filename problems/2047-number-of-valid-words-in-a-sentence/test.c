#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countValidWords(char *sentence);

int main(void)
{
    char s1[] = "cat and  dog";
    CHECK_EQ_INT(countValidWords(s1), 3);

    char s2[] = "!this  1-s b8d!";
    CHECK_EQ_INT(countValidWords(s2), 0);

    char s3[] = "alice and  bob are playing stone-game10";
    CHECK_EQ_INT(countValidWords(s3), 5);

    char s4[] = "he bought 2 pencils, 3 erasers, and 1 pencil-sharpener.";
    CHECK_EQ_INT(countValidWords(s4), 6);

    char s5[] = "a-b-c";
    CHECK_EQ_INT(countValidWords(s5), 0);

    char s6[] = "abc";
    CHECK_EQ_INT(countValidWords(s6), 1);

    char s7[] = "-abc";
    CHECK_EQ_INT(countValidWords(s7), 0);

    char s8[] = "abc-";
    CHECK_EQ_INT(countValidWords(s8), 0);

    char s9[] = "a!b";
    CHECK_EQ_INT(countValidWords(s9), 0);

    char s10[] = "a.";
    CHECK_EQ_INT(countValidWords(s10), 1);

    puts("2047. Number of Valid Words in a Sentence: OK");
    return 0;
}
