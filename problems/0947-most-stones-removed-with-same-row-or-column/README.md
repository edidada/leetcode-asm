# 947. Most Stones Removed with Same Row or Column

并查集把所有同行或同列的石头连通，每个连通块最终能删到只剩一个，因此答案是 `石头总数 - 连通块数`。

- 时间 O(n^2 α(n))，空间 O(n)。