#include <stdbool.h>
#include "test_util.h"

bool scoreBalance(char *s);

int main(void)
{
    char a[] = "adcb";
    CHECK(scoreBalance(a) == true);
    char b[] = "bace";
    CHECK(scoreBalance(b) == false);
    char c[] = "aa";
    CHECK(scoreBalance(c) == true);
    char d[] = "aabb";
    CHECK(scoreBalance(d) == false);
    char e[] = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
    CHECK(scoreBalance(e) == true);

    puts("3707. Equal Score Substrings: OK");
    return 0;
}
