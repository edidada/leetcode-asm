#include "test_util.h"

int maxEnvelopes(int **envelopes, int envelopesSize, int *envelopesColSize);

int main(void)
{
    {
        int e0[] = {5, 4};
        int e1[] = {6, 4};
        int e2[] = {6, 7};
        int e3[] = {2, 3};
        int *e[] = {e0, e1, e2, e3};
        int cs = 2;
        CHECK_EQ_INT(maxEnvelopes(e, 4, &cs), 3);
    }
    {
        int e0[] = {1, 1};
        int e1[] = {1, 1};
        int e2[] = {1, 1};
        int *e[] = {e0, e1, e2};
        int cs = 2;
        CHECK_EQ_INT(maxEnvelopes(e, 3, &cs), 1);
    }
    {
        int e0[] = {4, 5};
        int e1[] = {4, 6};
        int e2[] = {6, 7};
        int e3[] = {2, 3};
        int e4[] = {1, 1};
        int *e[] = {e0, e1, e2, e3, e4};
        int cs = 2;
        CHECK_EQ_INT(maxEnvelopes(e, 5, &cs), 4);
    }
    puts("354. Russian Doll Envelopes: OK");
    return 0;
}