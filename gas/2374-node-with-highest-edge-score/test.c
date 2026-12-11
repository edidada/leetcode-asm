#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int edgeScore(int *edges, int edgesSize);

int main(void)
{
    int a1[] = {1, 0, 0, 0, 0, 7, 7, 5};
    CHECK_EQ_INT(edgeScore(a1, 8), 7);

    int a2[] = {2, 0, 0, 2};
    CHECK_EQ_INT(edgeScore(a2, 4), 0);

    int a3[] = {1, 0};
    CHECK_EQ_INT(edgeScore(a3, 2), 0);

    int a4[] = {0};
    CHECK_EQ_INT(edgeScore(a4, 1), 0);

    int a5[] = {1, 0, 0, 1};
    CHECK_EQ_INT(edgeScore(a5, 4), 0);

    puts("2374. Node With Highest Edge Score: OK");
    return 0;
}
