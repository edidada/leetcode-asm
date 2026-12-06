#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *successfulPairs(int *spells, int spellsSize, int *potions,
                     int potionsSize, long long success, int *returnSize);

int main(void)
{
    int s1[] = {5, 1, 3};
    int p1[] = {1, 2, 3, 4, 5};
    int e1[] = {4, 0, 3};
    int n1 = -1;
    int *r1 = successfulPairs(s1, 3, p1, 5, 7, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int s2[] = {3, 1, 2};
    int p2[] = {8, 5, 8};
    int e2[] = {2, 0, 2};
    int n2 = -1;
    int *r2 = successfulPairs(s2, 3, p2, 3, 16, &n2);
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int s3[] = {1};
    int p3[] = {1};
    int e3[] = {1};
    int n3 = -1;
    int *r3 = successfulPairs(s3, 1, p3, 1, 1, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int s4[] = {1};
    int p4[] = {1};
    int e4[] = {0};
    int n4 = -1;
    int *r4 = successfulPairs(s4, 1, p4, 1, 2, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    puts("2300. Successful Pairs of Spells and Potions: OK");
    return 0;
}
