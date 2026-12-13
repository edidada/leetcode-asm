#include "leetcode.h"
#include "test_util.h"

int networkDelayTime(int **times, int timesSize, int *timesColSize, int n, int k);

int main(void)
{
    int t1a[] = {2, 1, 1}, t1b[] = {2, 3, 1}, t1c[] = {3, 4, 1};
    int *t1[] = {t1a, t1b, t1c};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(networkDelayTime(t1, 3, c1, 4, 2), 2);

    int t2a[] = {1, 2, 1};
    int *t2[] = {t2a};
    int c2[] = {3};
    CHECK_EQ_INT(networkDelayTime(t2, 1, c2, 2, 1), 1);

    int t3a[] = {1, 2, 1};
    int *t3[] = {t3a};
    int c3[] = {3};
    CHECK_EQ_INT(networkDelayTime(t3, 1, c3, 2, 2), -1);

    puts("743. Network Delay Time: OK");
    return 0;
}