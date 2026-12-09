#include <stdbool.h>
#include "test_util.h"

int uniqueMorseRepresentations(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"gin", "zen", "gig", "msg"};
    CHECK_EQ_INT(uniqueMorseRepresentations(w1, 4), 2);

    char *w2[] = {"a"};
    CHECK_EQ_INT(uniqueMorseRepresentations(w2, 1), 1);

    char *w3[] = {"a", "a", "a"};
    CHECK_EQ_INT(uniqueMorseRepresentations(w3, 3), 1);

    char *w4[] = {"rwjje", "aittjje", "auyzn", "rgntnl", "aman"};
    CHECK_EQ_INT(uniqueMorseRepresentations(w4, 5), 4);

    puts("804. Unique Morse Code Words: OK");
    return 0;
}