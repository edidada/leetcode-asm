# 4048. Count Values with Equally Spaced Occurrences I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-values-with-equally-spaced-occurrences-i/)

## 思路

对每个数值只在它首次出现时处理：扫描全数组收集前三个出现位置，若恰好 3 次且 `p2-p1 == p3-p2` 就计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
