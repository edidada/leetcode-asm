#include <stdbool.h>
#include "test_util.h"

bool isAdjacentDiffAtMostTwo(char *s);

int main(void)
{
    char a[] = "132";
    CHECK_EQ_INT(isAdjacentDiffAtMostTwo(a), 1);
    char b[] = "195";
    CHECK_EQ_INT(isAdjacentDiffAtMostTwo(b), 0);
    char c[] = "9";
    CHECK_EQ_INT(isAdjacentDiffAtMostTwo(c), 1);
    char d[] = "1964";
    CHECK_EQ_INT(isAdjacentDiffAtMostTwo(d), 0);
    char e[] = "202";
    CHECK_EQ_INT(isAdjacentDiffAtMostTwo(e), 1);

    puts("3931. Check Adjacent Digit Differences: OK");
    return 0;
}