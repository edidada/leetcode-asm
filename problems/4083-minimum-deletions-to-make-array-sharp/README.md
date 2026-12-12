# 4083. Minimum Deletions to Make Array Sharp

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-array-sharp/)

## 思路

`x XOR y == 0` 当且仅当 `x == y`，所以只需让相邻元素不相等；每个相等连续段保留一个元素，答案就是 `n - 段数`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
