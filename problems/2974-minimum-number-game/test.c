#include "test_util.h"

int *numberGame(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {5, 4, 2, 3};
    int w1[] = {3, 2, 5, 4};
    int n1 = -1;
    int *r1 = numberGame(a1, 4, &n1);
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, w1, 4);

    int a2[] = {2, 5};
    int w2[] = {5, 2};
    int n2 = -1;
    int *r2 = numberGame(a2, 2, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, w2, 2);

    int a3[] = {1};
    int w3[] = {1};
    int n3 = -1;
    int *r3 = numberGame(a3, 1, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, w3, 1);

    puts("2974. Minimum Number Game: OK");
    return 0;
}
