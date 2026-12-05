#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool makeEqual(char **words, int wordsSize);

int main(void)
{
    char *words1[] = {"abc", "aabc", "bc"};
    CHECK(makeEqual(words1, 3));

    char *words2[] = {"ab", "a"};
    CHECK(!makeEqual(words2, 2));

    char *words3[] = {"a", "a", "a"};
    CHECK(makeEqual(words3, 3));

    char *words4[] = {"ab", "ab", "ab"};
    CHECK(makeEqual(words4, 3));

    char *words5[] = {"a", "b"};
    CHECK(!makeEqual(words5, 2));

    char *words6[] = {"abc", "bc", "c"};
    CHECK(!makeEqual(words6, 3));

    char *words7[] = {"aaaa", "aaaa", "aaaa"};
    CHECK(makeEqual(words7, 3));

    char *words8[] = {"abc", "abc", "abc", "abc"};
    CHECK(makeEqual(words8, 4));

    char *words9[] = {"a", "b", "c", "d"};
    CHECK(!makeEqual(words9, 4));

    char *words10[] = {"aa", "bb", "cc", "dd"};
    CHECK(!makeEqual(words10, 4));

    puts("1897. Redistribute Characters to Make All Strings Equal: OK");
    return 0;
}
