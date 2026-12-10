#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *firstPalindrome(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"abc", "car", "ada", "racecar", "cool"};
    CHECK_STR_EQ(firstPalindrome(w1, 5), "ada");

    char *w2[] = {"notapalindrome", "racecar"};
    CHECK_STR_EQ(firstPalindrome(w2, 2), "racecar");

    char *w3[] = {"def", "ghi"};
    CHECK_STR_EQ(firstPalindrome(w3, 2), "");

    char *w4[] = {"a"};
    CHECK_STR_EQ(firstPalindrome(w4, 1), "a");

    char *w5[] = {"aa", "bb"};
    CHECK_STR_EQ(firstPalindrome(w5, 2), "aa");

    char *w6[] = {"ab", "ba", "aba"};
    CHECK_STR_EQ(firstPalindrome(w6, 3), "aba");

    puts("2108. Find First Palindromic String in the Array: OK");
    return 0;
}
