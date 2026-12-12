# 3890. Integers With Multiple Sum of Two Cubes（GAS 版）

[LeetCode](https://leetcode.com/problems/integers-with-multiple-sum-of-two-cubes/)

## 思路

按 `b` 从小到大的顺序枚举 `a <= b`，只把 `a^3 + b^3 <= n` 的和写进表；全部枚举完排序，再按值分组统计次数，出现至少两次的值收集为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^(2/3) log n)
- 空间：O(n^(2/3))

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
