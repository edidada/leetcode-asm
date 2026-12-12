#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool doesAliceWin(char *s);

int main(void)
{
    static char a1[32];
    static char a2[32];
    static char a3[32];
    static char a4[32];
    static char a5[32];

    strcpy(a1, "leetcoder");
    strcpy(a2, "bbcd");
    strcpy(a3, "a");
    strcpy(a4, "xyz");
    strcpy(a5, "");

    CHECK(doesAliceWin(a1) == true);
    CHECK(doesAliceWin(a2) == false);
    CHECK(doesAliceWin(a3) == true);
    CHECK(doesAliceWin(a4) == false);
    CHECK(doesAliceWin(a5) == false);

    puts("3227. Vowels Game in a String: OK");
    return 0;
}
