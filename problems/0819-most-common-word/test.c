#include <stdbool.h>
#include "test_util.h"

char *mostCommonWord(char *paragraph, char **banned, int bannedSize);

int main(void)
{
    char *b1[] = {"hit"};
    CHECK_STR_EQ(mostCommonWord("Bob hit a ball, the hit BALL flew far after it was hit.", b1, 1), "ball");

    char *b2[] = {"a"};
    CHECK_STR_EQ(mostCommonWord("a b", b2, 1), "b");

    char *b3[] = {"bob", "hit"};
    CHECK_STR_EQ(mostCommonWord("Bob hit a ball, the hit BALL flew far after it was hit.", b3, 2), "ball");

    char *b4[] = {"x"};
    CHECK_STR_EQ(mostCommonWord("x y y", b4, 1), "y");

    puts("819. Most Common Word: OK");
    return 0;
}