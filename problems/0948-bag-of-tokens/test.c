#include "test_util.h"

int bagOfTokensScore(int *tokens, int tokensSize, int power);

int main(void)
{
    int a[] = {100};
    CHECK_EQ_INT(bagOfTokensScore(a, 1, 50), 0);
    int b[] = {200, 100};
    CHECK_EQ_INT(bagOfTokensScore(b, 2, 150), 1);
    int c[] = {100, 200, 300, 400};
    CHECK_EQ_INT(bagOfTokensScore(c, 4, 200), 2);
    puts("948. Bag of Tokens: OK");
    return 0;
}