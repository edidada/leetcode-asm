# 3784. Minimum Deletion Cost to Make All Characters Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-deletion-cost-to-make-all-characters-equal/)

## 思路

最终只能保留一种字符，其余全删。对每个字符统计其代价总和，保留总和最大的那种最划算，答案为 `总代价 - max(sum_c)`，用 64 位累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
