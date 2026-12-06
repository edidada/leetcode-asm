#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *arrangeWords(char *text);

int main(void)
{
    char t1[] = "LeetCode is cool";
    CHECK_STR_EQ(arrangeWords(t1), "Is cool leetcode");

    char t2[] = "Keep calm and code on";
    CHECK_STR_EQ(arrangeWords(t2), "On and keep calm code");

    char t3[] = "To be or not to be";
    CHECK_STR_EQ(arrangeWords(t3), "To be or to be not");

    char t4[] = "a";
    CHECK_STR_EQ(arrangeWords(t4), "A");

    char t5[] = "AB cd";
    CHECK_STR_EQ(arrangeWords(t5), "Ab cd");

    char t6[] = "Hello World";
    CHECK_STR_EQ(arrangeWords(t6), "Hello world");

    puts("1451. Rearrange Words in a Sentence: OK");
    return 0;
}
