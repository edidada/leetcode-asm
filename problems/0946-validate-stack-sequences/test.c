#include "test_util.h"

int validateStackSequences(int *pushed, int pushedSize, int *popped, int poppedSize);

int main(void)
{
    int p1[] = {1, 2, 3, 4, 5}, q1[] = {4, 5, 3, 2, 1};
    CHECK_EQ_INT(validateStackSequences(p1, 5, q1, 5), 1);
    int p2[] = {1, 2, 3, 4, 5}, q2[] = {4, 3, 5, 1, 2};
    CHECK_EQ_INT(validateStackSequences(p2, 5, q2, 5), 0);
    puts("946. Validate Stack Sequences: OK");
    return 0;
}