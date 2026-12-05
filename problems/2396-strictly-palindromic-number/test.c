#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isStrictlyPalindromic(int n);

int main(void)
{
    CHECK(!isStrictlyPalindromic(4));
    CHECK(!isStrictlyPalindromic(5));
    CHECK(!isStrictlyPalindromic(9));
    CHECK(!isStrictlyPalindromic(10));
    CHECK(!isStrictlyPalindromic(100));
    CHECK(!isStrictlyPalindromic(1000));

    puts("2396. Strictly Palindromic Number: OK");
    return 0;
}
