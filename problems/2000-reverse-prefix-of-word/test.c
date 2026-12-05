#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *reversePrefix(char *word, char ch);

int main(void)
{
    char w1[] = "abcdefd";
    CHECK_STR_EQ(reversePrefix(w1, 'd'), "dcbaefd");

    char w2[] = "xyxzxe";
    CHECK_STR_EQ(reversePrefix(w2, 'z'), "zxyxxe");

    char w3[] = "abcd";
    CHECK_STR_EQ(reversePrefix(w3, 'z'), "abcd");

    char w4[] = "a";
    CHECK_STR_EQ(reversePrefix(w4, 'a'), "a");

    char w5[] = "abba";
    CHECK_STR_EQ(reversePrefix(w5, 'b'), "baba");

    char w6[] = "abcabc";
    CHECK_STR_EQ(reversePrefix(w6, 'c'), "cbaabc");

    puts("2000. Reverse Prefix of Word: OK");
    return 0;
}
