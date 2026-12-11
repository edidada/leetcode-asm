# 2310. Sum of Numbers With Units Digit K（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-numbers-with-units-digit-k/)

## 思路

假设用了 `count` 个数，每个数的个位都是 `k`。这 `count` 个数对个位的总贡献是 `count * k`。

如果 `count * k <= num` 且 `(num - count * k) % 10 == 0`，那么剩余部分可以全部用整十数凑出，这 `count` 个数就合法。

从 `count = 1` 枚举到 10（因为个位状态最多 10 种），第一个合法值就是最少个数。`num == 0` 时答案为 0。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

