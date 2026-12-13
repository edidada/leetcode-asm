#include "leetcode.h"
#include "test_util.h"

int minMutation(char *startGene, char *endGene, char **bank, int bankSize);

int main(void)
{
    {
        char *bank[] = {"AACCGGTA"};
        CHECK_EQ_INT(minMutation("AACCGGTT", "AACCGGTA", bank, 1), 1);
    }
    {
        char *bank[] = {"AACCGGTA", "AACCGCTA", "AAACGGTA"};
        CHECK_EQ_INT(minMutation("AACCGGTT", "AAACGGTA", bank, 3), 2);
    }
    {
        char *bank[] = {"AAAACCCC", "AAACCCCC", "AACCCCCC"};
        CHECK_EQ_INT(minMutation("AAAAACCC", "AACCCCCC", bank, 3), 3);
    }
    {
        char *bank[] = {"AACCGGTA"};
        CHECK_EQ_INT(minMutation("AACCGGTT", "AACCGGTC", bank, 1), -1);
        CHECK_EQ_INT(minMutation("AACCGGTT", "AACCGGTT", bank, 1), 0);
    }
    puts("433. Minimum Genetic Mutation: OK");
    return 0;
}