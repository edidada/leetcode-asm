# 2749. Minimum Operations to Make the Integer Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-integer-zero/)

## 思路

设操作次数为 `k`，则最终减少的总量为 `k * num2`，剩余值为 `v = num1 - k * num2`。把 `v` 拆成恰好 `k` 个 2 的幂（允许重复），可行当且仅当：

- `v >= 0`
- `popcount(v) <= k`（至少要这么多个 2 的幂）
- `k <= v`（每个 2 的幂最少为 1）

从小到大枚举 `k`（最多 64 次即可覆盖所有情况），第一个满足条件的 `k` 就是答案，否则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(64 * log(num1))
- 空间：O(1)

