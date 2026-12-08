#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool reportSpam(char **message, int messageSize,
                char **bannedWords, int bannedWordsSize);

int main(void)
{
    char *m1[] = {"hello", "world", "leetcode"};
    char *b1[] = {"world", "hello"};
    CHECK(reportSpam(m1, 3, b1, 2));

    char *m2[] = {"hello", "programming", "fun"};
    char *b2[] = {"world", "programming", "leetcode"};
    CHECK(!reportSpam(m2, 3, b2, 3));

    char *m3[] = {"a", "a"};
    char *b3[] = {"a"};
    CHECK(reportSpam(m3, 2, b3, 1));

    char *m4[] = {"a"};
    char *b4[] = {"a"};
    CHECK(!reportSpam(m4, 1, b4, 1));

    char *m5[] = {"x", "y", "z"};
    char *b5[] = {"q", "r"};
    CHECK(!reportSpam(m5, 3, b5, 2));

    char *m6[] = {"hello", "world", "leetcode"};
    char *b6[] = {"world", "leetcode", "hello"};
    CHECK(reportSpam(m6, 3, b6, 3));

    char *m7[] = {"spam", "eggs", "spam", "spam"};
    char *b7[] = {"spam"};
    CHECK(reportSpam(m7, 4, b7, 1));

    puts("3295. Report Spam Message: OK");
    return 0;
}
