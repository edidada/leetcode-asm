#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPermutations(int *complexity, int complexitySize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(countPermutations(a1, 3), 2);

    int a2[] = {3, 3, 3, 4, 4, 4};
    CHECK_EQ_INT(countPermutations(a2, 6), 0);

    int a3[] = {1, 2};
    CHECK_EQ_INT(countPermutations(a3, 2), 1);

    int a4[] = {2, 3, 4};
    CHECK_EQ_INT(countPermutations(a4, 3), 2);

    int a5[] = {1, 3, 2, 4};
    CHECK_EQ_INT(countPermutations(a5, 4), 6);

    int a6[] = {5, 6, 7};
    CHECK_EQ_INT(countPermutations(a6, 3), 2);

    int a7[] = {2, 2, 3};
    CHECK_EQ_INT(countPermutations(a7, 3), 0);

    int a8[] = {1, 2, 3, 4, 5, 6, 7, 8};
    CHECK_EQ_INT(countPermutations(a8, 8), 5040);

    puts("3577. Count the Number of Computer Unlocking Permutations: OK");
    return 0;
}
