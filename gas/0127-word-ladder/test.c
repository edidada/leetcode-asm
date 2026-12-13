#include "test_util.h"

int ladderLength(char *beginWord, char *endWord, char **wordList, int wordListSize);

int main(void)
{
    {
        char *w[] = {"hot", "dot", "dog", "lot", "log", "cog"};
        CHECK_EQ_INT(ladderLength("hit", "cog", w, 6), 5);
    }
    {
        char *w[] = {"hot", "dot", "dog", "lot", "log"};
        CHECK_EQ_INT(ladderLength("hit", "cog", w, 5), 0);
    }
    {
        char *w[] = {"a", "b", "c"};
        CHECK_EQ_INT(ladderLength("a", "c", w, 3), 2);
    }
    {
        char *w[] = {"dot"};
        CHECK_EQ_INT(ladderLength("hot", "dot", w, 1), 2);
    }

    puts("127. Word Ladder: OK");
    return 0;
}