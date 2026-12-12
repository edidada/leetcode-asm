#include <stdbool.h>
#include "test_util.h"

bool isPalindromic(char *s);

int main(void)
{
    char a[] = "ff";
    CHECK_EQ_INT(isPalindromic(a), 1);
    char b[] = "a";
    CHECK_EQ_INT(isPalindromic(b), 0);
    char c[] = "ab";
    CHECK_EQ_INT(isPalindromic(c), 0);
    char d[] = "";
    CHECK_EQ_INT(isPalindromic(d), 1);

    puts("4030. Check ASCII Palindromic: OK");
    return 0;
}