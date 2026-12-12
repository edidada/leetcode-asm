# 932. Beautiful Array（GAS 版）

[LeetCode](https://leetcode.com/problems/beautiful-array/)

## 思路

按 `beautiful(n) = 2*beautiful(⌈n/2⌉)-1 ∥ 2*beautiful(⌊n/2⌋)` 的结构，对每个位置追踪它逐层落在奇数支还是偶数支，再从最内层向外套 `2v-1` / `2v`，即可直接算出该位置的数值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
