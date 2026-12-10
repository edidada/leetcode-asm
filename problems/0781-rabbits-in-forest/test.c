#include "test_util.h"

int numRabbits(int *answers, int answersSize);

int main(void)
{
    int a1[] = {1, 1, 2};
    CHECK_EQ_INT(numRabbits(a1, 3), 5);
    int a2[] = {10, 10, 10};
    CHECK_EQ_INT(numRabbits(a2, 3), 11);
    int a3[] = {0};
    CHECK_EQ_INT(numRabbits(a3, 1), 1);
    int a4[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(numRabbits(a4, 5), 6);
    int a5[] = {0, 0, 1, 1, 1};
    CHECK_EQ_INT(numRabbits(a5, 5), 6);
    puts("781. Rabbits in Forest: OK");
    return 0;
}