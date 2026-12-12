# 1013. Partition Array Into Three Parts With Equal Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-into-three-parts-with-equal-sum/)

## 思路

三段相等意味着总和必须能被 3 整除，且每段和都等于 `sum/3`。累加前缀，每当累计值正好等于 `target` 就切一段、清零继续；最后统计切出的段数是否不少于 3。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。