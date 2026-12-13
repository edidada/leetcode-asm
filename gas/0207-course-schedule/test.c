#include <stdbool.h>
#include "test_util.h"

bool canFinish(int numCourses, int **prerequisites, int prerequisitesSize, int *prerequisitesColSize);

int main(void)
{
    {
        int p0[] = {1, 0};
        int *p[] = {p0};
        int c[] = {2};
        CHECK(canFinish(2, p, 1, c));
    }
    {
        int p0[] = {1, 0};
        int p1[] = {0, 1};
        int *p[] = {p0, p1};
        int c[] = {2, 2};
        CHECK(!canFinish(2, p, 2, c));
    }
    {
        int p0[] = {1, 0};
        int p1[] = {2, 1};
        int p2[] = {3, 2};
        int *p[] = {p0, p1, p2};
        int c[] = {2, 2, 2};
        CHECK(canFinish(4, p, 3, c));
    }

    puts("207. Course Schedule: OK");
    return 0;
}