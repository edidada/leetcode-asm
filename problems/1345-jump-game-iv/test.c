#include "test_util.h"

int minJumps(int *arr, int arrSize);

int main(void)
{
    int a[] = {100, -23, -23, 404, 100, 23, 23, 23, 3, 404};
    CHECK_EQ_INT(minJumps(a, 10), 3);
    int b[] = {7};
    CHECK_EQ_INT(minJumps(b, 1), 0);
    int c[] = {7, 6, 9, 6, 9, 6, 9, 7};
    CHECK_EQ_INT(minJumps(c, 8), 1);
    int d[] = {6, 1, 9};
    CHECK_EQ_INT(minJumps(d, 3), 2);
    int e[] = {11, 22, 7, 7, 7, 7, 7, 7, 7, 22, 13};
    CHECK_EQ_INT(minJumps(e, 11), 3);
    puts("1345. Jump Game IV: OK");
    return 0;
}