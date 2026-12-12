#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minJumps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 4, 6};
    CHECK_EQ_INT(minJumps(a1, 4), 2);

    int a2[] = {2, 3, 4, 7, 9};
    CHECK_EQ_INT(minJumps(a2, 5), 2);

    int a3[] = {4, 6, 5, 8};
    CHECK_EQ_INT(minJumps(a3, 4), 3);

    int a4[] = {1};
    CHECK_EQ_INT(minJumps(a4, 1), 0);

    int a5[] = {2, 3};
    CHECK_EQ_INT(minJumps(a5, 2), 1);

    int a6[] = {2, 4, 8};
    CHECK_EQ_INT(minJumps(a6, 3), 1);

    int a7[] = {6, 2, 3};
    CHECK_EQ_INT(minJumps(a7, 3), 2);

    puts("3629. Minimum Jumps to Reach End via Prime Teleportation: OK");
    return 0;
}
