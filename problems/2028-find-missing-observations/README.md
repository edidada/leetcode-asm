# 2028. Find Missing Observations

[LeetCode](https://leetcode.com/problems/find-missing-observations/)

## 思路

所有 `rollsSize + n` 次投掷的总和为 `mean × (rollsSize + n)`，减去已知点数得到剩余点数和 `rem`。若 `rem` 不在 `[n, 6n]` 内则无解；否则令 `base = rem / n`、`extra = rem % n`，前 `extra` 次取 `base + 1`，其余取 `base`。

## 复杂度

- 时间：O(rollsSize + n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
