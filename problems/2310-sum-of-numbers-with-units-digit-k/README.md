# 2310. Sum of Numbers With Units Digit K

[LeetCode](https://leetcode.com/problems/sum-of-numbers-with-units-digit-k/)

## 思路

假设用了 `count` 个数，每个数的个位都是 `k`。这 `count` 个数对个位的总贡献是 `count * k`。

如果 `count * k <= num` 且 `(num - count * k) % 10 == 0`，那么剩余部分可以全部用整十数凑出，这 `count` 个数就合法。

从 `count = 1` 枚举到 10（因为个位状态最多 10 种），第一个合法值就是最少个数。`num == 0` 时答案为 0。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
