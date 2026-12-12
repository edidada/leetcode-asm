# 2896. Apply Operations to Make Two Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-two-strings-equal/)

## 思路

先把不一致的位置记下来（p[0..m-1]）。相邻翻转一次只改变两个位置的奇偶性，因此两串 1 的总个数必须同奇偶，否则无解；同时 m 一定为偶数。

dp[i] 表示消掉前 i 个不一致位置的最小代价：

- dp[1] = x；
- dp[i] = min(dp[i-1] + x, dp[i-2] + min(x, 2*(p[i-1] - p[i-2])))：
  前一种是把 p[i-1] 与别的异或位配对（花 x），后一种是把相邻两个不一致位置用区间翻转直接抵消（代价 2*距离，超过 x 就不如直接配对）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
