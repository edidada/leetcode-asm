#include "test_util.h"

int *deckRevealedIncreasing(int *deck, int deckSize, int *returnSize);

int main(void)
{
    int a[] = {17, 13, 11, 2, 3, 5, 7};
    int n = 0;
    int *r = deckRevealedIncreasing(a, 7, &n);
    CHECK_EQ_INT(n, 7);
    int exp[] = {2, 13, 3, 11, 5, 17, 7};
    CHECK_INT_ARRAY(r, exp, 7);
    int b[] = {1, 1000};
    int n2 = 0;
    int *r2 = deckRevealedIncreasing(b, 2, &n2);
    int exp2[] = {1, 1000};
    CHECK_INT_ARRAY(r2, exp2, 2);
    puts("950. Reveal Cards In Increasing Order: OK");
    return 0;
}