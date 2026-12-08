#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *answerString(char *word, int numFriends);

int main(void)
{
    char a1[] = "dbca";
    CHECK_STR_EQ(answerString(a1, 2), "dbc");

    char a2[] = "gggg";
    CHECK_STR_EQ(answerString(a2, 4), "g");

    char a3[] = "aann";
    CHECK_STR_EQ(answerString(a3, 2), "nn");

    char a4[] = "dbca";
    CHECK_STR_EQ(answerString(a4, 1), "dbca");

    char a5[] = "abc";
    CHECK_STR_EQ(answerString(a5, 3), "c");

    char a6[] = "xzy";
    CHECK_STR_EQ(answerString(a6, 2), "zy");

    char a7[] = "aaaa";
    CHECK_STR_EQ(answerString(a7, 2), "aaa");

    char a8[] = "a";
    CHECK_STR_EQ(answerString(a8, 1), "a");

    char a9[] = "aazz";
    CHECK_STR_EQ(answerString(a9, 2), "zz");

    char a10[] = "zzab";
    CHECK_STR_EQ(answerString(a10, 2), "zza");

    puts("3403. Find the Lexicographically Largest String From the Box I: OK");
    return 0;
}
