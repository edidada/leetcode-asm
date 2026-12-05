#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int closetTarget(char **words, int wordsSize, char *target, int startIndex);

int main(void)
{
    char *w1[] = {"hello", "i", "am", "leetcode", "hello"};
    CHECK_EQ_INT(closetTarget(w1, 5, "hello", 1), 1);
    CHECK_EQ_INT(closetTarget(w1, 5, "hello", 0), 0);
    CHECK_EQ_INT(closetTarget(w1, 5, "helloworld", 1), -1);

    char *w2[] = {"a", "b", "c"};
    CHECK_EQ_INT(closetTarget(w2, 3, "b", 1), 0);
    CHECK_EQ_INT(closetTarget(w2, 3, "a", 0), 0);

    char *w3[] = {"a", "b", "c", "a"};
    CHECK_EQ_INT(closetTarget(w3, 4, "a", 2), 1);

    char *w4[] = {"i", "eat", "leetcode"};
    CHECK_EQ_INT(closetTarget(w4, 3, "ate", 0), -1);

    char *w5[] = {"a", "b", "c", "d"};
    CHECK_EQ_INT(closetTarget(w5, 4, "a", 3), 1);
    CHECK_EQ_INT(closetTarget(w5, 4, "b", 3), 2);

    char *w6[] = {"abc", "def", "abc"};
    CHECK_EQ_INT(closetTarget(w6, 3, "abc", 1), 1);

    puts("2515. Shortest Distance to Target String in a Circular Array: OK");
    return 0;
}
