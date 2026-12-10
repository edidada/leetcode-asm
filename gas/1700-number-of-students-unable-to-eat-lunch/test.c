#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countStudents(int *students, int studentsSize,
                  int *sandwiches, int sandwichesSize);

int main(void)
{
    int s1[] = {1, 1, 0, 0};
    int w1[] = {0, 1, 0, 1};
    CHECK_EQ_INT(countStudents(s1, 4, w1, 4), 0);

    int s2[] = {1, 1, 1, 0, 0, 1};
    int w2[] = {1, 0, 0, 0, 1, 1};
    CHECK_EQ_INT(countStudents(s2, 6, w2, 6), 3);

    int s3[] = {1, 0, 1, 0};
    int w3[] = {0, 1, 1, 0};
    CHECK_EQ_INT(countStudents(s3, 4, w3, 4), 0);

    int s4[] = {0};
    int w4[] = {1};
    CHECK_EQ_INT(countStudents(s4, 1, w4, 1), 1);

    int s5[] = {0};
    int w5[] = {0};
    CHECK_EQ_INT(countStudents(s5, 1, w5, 1), 0);

    int s6[] = {1, 1, 1};
    int w6[] = {1, 1, 1};
    CHECK_EQ_INT(countStudents(s6, 3, w6, 3), 0);

    int s7[] = {0, 0, 0};
    int w7[] = {1, 0, 0};
    CHECK_EQ_INT(countStudents(s7, 3, w7, 3), 3);

    puts("1700. Number of Students Unable to Eat Lunch: OK");
    return 0;
}
