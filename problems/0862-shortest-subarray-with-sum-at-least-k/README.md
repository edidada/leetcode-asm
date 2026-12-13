# 862. Shortest Subarray with Sum at Least K

前缀和 + 单调递增队列：对每个右端点弹出满足 `pre[j]-pre[dq[head]] >= k` 的队首并更新答案，再维护队列按前缀和单调递增。

- 时间 O(n)，空间 O(n)。