#include <stdbool.h>
#include "test_util.h"

bool rotateString(char *s, char *goal);

int main(void)
{
    CHECK(rotateString("abcde", "cdeab"));
    CHECK(!rotateString("abcde", "abced"));
    CHECK(rotateString("a", "a"));
    CHECK(!rotateString("aa", "a"));
    CHECK(rotateString("", ""));

    puts("796. Rotate String: OK");
    return 0;
}
