#include "test_util.h"

long long *kthPalindrome(int *queries, int queriesSize, int intLength, int *returnSize);

int main(void)
{
    int q1[] = {1, 2, 3, 4, 5, 90};
    int rs = 0;
    long long *r = kthPalindrome(q1, 6, 3, &rs);
    long long e1[] = {101, 111, 121, 131, 141, 999};
    CHECK_EQ_INT(rs, 6);
    for (int i = 0; i < 6; ++i)
        CHECK_EQ_INT(r[i], e1[i]);

    int q2[] = {2, 4, 6};
    r = kthPalindrome(q2, 3, 4, &rs);
    long long e2[] = {1111, 1331, 1551};
    for (int i = 0; i < 3; ++i)
        CHECK_EQ_INT(r[i], e2[i]);

    int q3[] = {1, 2, 1000000000};
    r = kthPalindrome(q3, 3, 15, &rs);
    CHECK_EQ_INT(r[0], 100000000000001LL);
    CHECK_EQ_INT(r[1], 100000010000001LL);
    CHECK_EQ_INT(r[2], -1);

    puts("2217. Find Palindrome With Fixed Length: OK");
    return 0;
}
