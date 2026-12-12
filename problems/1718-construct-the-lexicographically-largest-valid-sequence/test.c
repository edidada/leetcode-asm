#include "test_util.h"

int *constructDistancedSequence(int n, int *returnSize);

int main(void)
{
    int n3[5] = {3, 1, 2, 3, 2};
    int rs = 0;
    int *r = constructDistancedSequence(3, &rs);
    CHECK_EQ_INT(rs, 5);
    CHECK_INT_ARRAY(r, n3, 5);

    int n5[9] = {5, 3, 1, 4, 3, 5, 2, 4, 2};
    r = constructDistancedSequence(5, &rs);
    CHECK_EQ_INT(rs, 9);
    CHECK_INT_ARRAY(r, n5, 9);

    int n1[1] = {1};
    r = constructDistancedSequence(1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, n1, 1);

    int n2[3] = {2, 1, 2};
    r = constructDistancedSequence(2, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, n2, 3);

    puts("1718. Construct the Lexicographically Largest Valid Sequence: OK");
    return 0;
}
