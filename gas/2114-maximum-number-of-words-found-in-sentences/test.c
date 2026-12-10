#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int mostWordsFound(char **sentences, int sentencesSize);

int main(void)
{
    char *a1[] = {
        "alice and bob love leetcode",
        "i think so too",
        "this is great thanks very much"
    };
    CHECK_EQ_INT(mostWordsFound(a1, 3), 6);

    char *a2[] = {
        "please wait",
        "continue to fight",
        "continue to win"
    };
    CHECK_EQ_INT(mostWordsFound(a2, 3), 3);

    char *a3[] = {"hello"};
    CHECK_EQ_INT(mostWordsFound(a3, 1), 1);

    char *a4[] = {"a b c d e f g"};
    CHECK_EQ_INT(mostWordsFound(a4, 1), 7);

    char *a5[] = {"one", "two words", "three words here"};
    CHECK_EQ_INT(mostWordsFound(a5, 3), 3);

    puts("2114. Maximum Number of Words Found in Sentences: OK");
    return 0;
}
