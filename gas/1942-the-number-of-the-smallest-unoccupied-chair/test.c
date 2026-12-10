#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int smallestChair(int **times, int timesSize, int *timesColSize,
                  int targetFriend);

int main(void)
{
    int t1a[] = {1, 4};
    int t1b[] = {2, 3};
    int t1c[] = {3, 5};
    int *t1[] = {t1a, t1b, t1c};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(smallestChair(t1, 3, c1, 1), 1);

    int t2a[] = {1, 2};
    int t2b[] = {2, 3};
    int *t2[] = {t2a, t2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(smallestChair(t2, 2, c2, 1), 0);

    int t3a[] = {1, 5};
    int t3b[] = {2, 3};
    int t3c[] = {3, 4};
    int *t3[] = {t3a, t3b, t3c};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(smallestChair(t3, 3, c3, 2), 1);

    int t4a[] = {5, 10};
    int *t4[] = {t4a};
    int c4[] = {2};
    CHECK_EQ_INT(smallestChair(t4, 1, c4, 0), 0);

    int t5a[] = {3, 5};
    int t5b[] = {1, 4};
    int t5c[] = {2, 6};
    int *t5[] = {t5a, t5b, t5c};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(smallestChair(t5, 3, c5, 0), 2);

    puts("1942. The Number of the Smallest Unoccupied Chair: OK");
    return 0;
}
