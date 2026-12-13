#include "test_util.h"

int findMinDifference(char **timePoints, int timePointsSize);

int main(void)
{
    {
        char *t[] = {"23:59", "00:00"};
        CHECK_EQ_INT(findMinDifference(t, 2), 1);
    }
    {
        char *t[] = {"00:00", "23:59", "00:00"};
        CHECK_EQ_INT(findMinDifference(t, 3), 0);
    }
    {
        char *t[] = {"05:31", "22:08", "00:35"};
        CHECK_EQ_INT(findMinDifference(t, 3), 147);
    }
    {
        char *t[] = {"12:12", "12:13"};
        CHECK_EQ_INT(findMinDifference(t, 2), 1);
    }

    puts("539. Minimum Time Difference: OK");
    return 0;
}