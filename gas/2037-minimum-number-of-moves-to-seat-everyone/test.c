#include "test_util.h"

int minMovesToSeat(int *seats, int seatsSize, int *students, int studentsSize);

int main(void)
{
    int s1[] = {3, 1, 5}, t1[] = {2, 7, 4};
    CHECK_EQ_INT(minMovesToSeat(s1, 3, t1, 3), 4);
    int s2[] = {4, 1, 5, 9}, t2[] = {1, 3, 2, 6};
    CHECK_EQ_INT(minMovesToSeat(s2, 4, t2, 4), 7);
    int s3[] = {2, 2, 6, 6}, t3[] = {1, 3, 2, 6};
    CHECK_EQ_INT(minMovesToSeat(s3, 4, t3, 4), 4);
    puts("2037. Minimum Number of Moves to Seat Everyone: OK");
    return 0;
}
