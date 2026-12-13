#include "leetcode.h"
#include "test_util.h"

int numPermsDISequence(char *s);

int main(void)
{
    CHECK_EQ_INT(numPermsDISequence("D"), 1);
    CHECK_EQ_INT(numPermsDISequence("I"), 1);
    CHECK_EQ_INT(numPermsDISequence("DID"), 5);
    CHECK_EQ_INT(numPermsDISequence("DI"), 2);
    CHECK_EQ_INT(numPermsDISequence("ID"), 2);
    CHECK_EQ_INT(numPermsDISequence("DD"), 1);
    CHECK_EQ_INT(numPermsDISequence("II"), 1);
    puts("903. Valid Permutations for DI Sequence: OK");
    return 0;
}