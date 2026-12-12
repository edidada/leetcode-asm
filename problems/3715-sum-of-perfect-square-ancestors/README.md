# 3715. Sum of Perfect Square Ancestors

[LeetCode](https://leetcode.com/problems/sum-of-perfect-square-ancestors/)

## 思路

nums[i]*nums[a] 是完全平方等价于两个数的平方自由核（把成对的质因子全部去掉后剩下的部分）相同。先把每个数映射成平方自由核，再把树转成 CSR 邻接表做一次迭代 DFS，维护路径上每种核出现的次数：进入节点 u 时答案就加上当前计数，然后计数加一，离开时减一。

## 复杂度

- 时间：O(n sqrt(max nums))
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
