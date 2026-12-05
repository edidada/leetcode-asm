#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int canBeTypedWords(char *text, char *brokenLetters);

int main(void)
{
    char t1[] = "hello world";
    char b1[] = "ad";
    CHECK_EQ_INT(canBeTypedWords(t1, b1), 1);

    char t2[] = "leet code";
    char b2[] = "lt";
    CHECK_EQ_INT(canBeTypedWords(t2, b2), 1);

    char t3[] = "leet code";
    char b3[] = "e";
    CHECK_EQ_INT(canBeTypedWords(t3, b3), 0);

    char t4[] = "hello world";
    char b4[] = "";
    CHECK_EQ_INT(canBeTypedWords(t4, b4), 2);

    char t5[] = "a";
    char b5[] = "a";
    CHECK_EQ_INT(canBeTypedWords(t5, b5), 0);

    char t6[] = "abc def ghi";
    char b6[] = "xyz";
    CHECK_EQ_INT(canBeTypedWords(t6, b6), 3);

    puts("1935. Maximum Number of Words You Can Type: OK");
    return 0;
}
