#include "test_util.h"

double maxProbability(int n, int **edges, int edgesSize, int *edgesColSize,
                      double *succProb, int succProbSize, int start_node, int end_node);

int main(void)
{
    int e0[] = {0, 1}, e1[] = {1, 2}, e2[] = {0, 2};
    int *g1[] = {e0, e1, e2};
    int c1[] = {2, 2, 2};
    double p1[] = {0.5, 0.5, 0.2};
    double r1 = maxProbability(3, g1, 3, c1, p1, 3, 0, 2);
    CHECK(r1 > 0.2499 && r1 < 0.2501);

    int f0[] = {0, 1};
    int *g2[] = {f0};
    int c2[] = {2};
    double p2[] = {0.5};
    double r2 = maxProbability(3, g2, 1, c2, p2, 1, 0, 2);
    CHECK(r2 < 1e-9 && r2 > -1e-9);

    int h0[] = {0, 1}, h1[] = {1, 2}, h2[] = {2, 3};
    int *g3[] = {h0, h1, h2};
    int c3[] = {2, 2, 2};
    double p3[] = {0.5, 0.5, 0.5};
    double r3 = maxProbability(4, g3, 3, c3, p3, 3, 0, 3);
    CHECK(r3 > 0.1249 && r3 < 0.1251);

    int k0[] = {1, 4}, k1[] = {2, 4}, k2[] = {0, 4}, k3[] = {0, 3}, k4[] = {1, 3};
    int *g4[] = {k0, k1, k2, k3, k4};
    int c4[] = {2, 2, 2, 2, 2};
    double p4[] = {0.37, 0.17, 0.93, 0.23, 0.39};
    double r4 = maxProbability(5, g4, 5, c4, p4, 5, 3, 4);
    CHECK(r4 > 0.2138 && r4 < 0.2140);

    puts("1514. Path with Maximum Probability: OK");
    return 0;
}
