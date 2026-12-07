# 2749. Minimum Operations to Make the Integer Zero

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-integer-zero/)

## 思路

设操作次数为 `k`，则最终减少的总量为 `k * num2`，剩余值为 `v = num1 - k * num2`。把 `v` 拆成恰好 `k` 个 2 的幂（允许重复），可行当且仅当：

- `v >= 0`
- `popcount(v) <= k`（至少要这么多个 2 的幂）
- `k <= v`（每个 2 的幂最少为 1）

从小到大枚举 `k`（最多 64 次即可覆盖所有情况），第一个满足条件的 `k` 就是答案，否则返回 -1。

## 复杂度

- 时间：O(64 * log(num1))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
