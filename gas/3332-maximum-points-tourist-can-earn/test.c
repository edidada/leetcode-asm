#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxScore(int n, int k, int **stayScore, int stayScoreSize,
             int *stayScoreColSize, int **travelScore, int travelScoreSize,
             int *travelScoreColSize);

static void check_case(int n, int k, int **stay, int **travel, int expected)
{
    int cols = n;
    int result = maxScore(n, k, stay, k, &cols, travel, n, &cols);
    CHECK_EQ_INT(result, expected);
}

int main(void)
{
    int s1r[] = {2, 3};
    int *s1[] = {s1r};
    int t1a[] = {0, 2};
    int t1b[] = {1, 0};
    int *t1[] = {t1a, t1b};
    check_case(2, 1, s1, t1, 3);

    int s2a[] = {3, 4, 2};
    int s2b[] = {2, 1, 2};
    int *s2[] = {s2a, s2b};
    int t2a[] = {0, 2, 1};
    int t2b[] = {2, 0, 4};
    int t2c[] = {3, 2, 0};
    int *t2[] = {t2a, t2b, t2c};
    check_case(3, 2, s2, t2, 8);

    int s3a[] = {1};
    int s3b[] = {2};
    int *s3[] = {s3a, s3b};
    int t3a[] = {0};
    int *t3[] = {t3a};
    check_case(1, 2, s3, t3, 3);

    int s4a[] = {1, 2};
    int s4b[] = {3, 4};
    int *s4[] = {s4a, s4b};
    int t4a[] = {0, 10};
    int t4b[] = {10, 0};
    int *t4[] = {t4a, t4b};
    check_case(2, 2, s4, t4, 20);

    puts("3332. Maximum Points Tourist Can Earn: OK");
    return 0;
}
