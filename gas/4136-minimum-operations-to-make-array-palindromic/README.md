# 4136. Minimum Operations to Make Array Palindromic（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-palindromic/)

## 思路

「把所有 x 换成 y」等价于合并两个数值所属的连通块。对每对对称位置 (nums[i], nums[n-1-i])，若不等就把两个数值连一条边；每个连通块内涉及 k 个不同数值时需要 k-1 次操作。答案 = 参与过不等对的数值个数 - 这些数值形成的连通块个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- `qsort@PLT` 前保证 16 字节栈对齐（6 次 `push` 后 `subq $56`）；比较函数写成 `.Las_cmp_int` 并用 `leaq .Las_cmp_int(%rip), %rcx` 传参；并查集用负的「集合大小」表示根，按大小合并。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
