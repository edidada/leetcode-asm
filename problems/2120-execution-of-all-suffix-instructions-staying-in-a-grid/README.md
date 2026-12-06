# 2120. Execution of All Suffix Instructions Staying in a Grid

[LeetCode](https://leetcode.com/problems/execution-of-all-suffix-instructions-staying-in-a-grid/)

## 思路

对每个后缀起点 `i`，从 `startPos` 开始逐条执行指令；每执行一条就检查是否还在 `n x n` 网格内，出界则停止。记录每个后缀成功执行的步数。

## 复杂度

- 时间：O(n * |s|)
- 空间：O(|s|)（返回数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
