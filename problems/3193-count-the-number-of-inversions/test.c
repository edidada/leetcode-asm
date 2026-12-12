#include "test_util.h"

int numberOfPermutations(int n, int **requirements, int requirementsSize, int *requirementsColSize);

int main(void)
{
    int cs1[] = {2};
    int *r1[] = {(int[]){2, 2}, (int[]){0, 0}};
    CHECK_EQ_INT(numberOfPermutations(3, r1, 2, cs1), 2);

    int *r2[] = {(int[]){1, 0}, (int[]){0, 0}};
    CHECK_EQ_INT(numberOfPermutations(2, r2, 2, cs1), 1);

    int *r3[] = {(int[]){1, 1}, (int[]){0, 0}};
    CHECK_EQ_INT(numberOfPermutations(2, r3, 2, cs1), 1);

    int *r4[] = {(int[]){3, 3}, (int[]){0, 0}};
    CHECK_EQ_INT(numberOfPermutations(4, r4, 2, cs1), 6);

    puts("3193. Count the Number of Inversions: OK");
    return 0;
}
