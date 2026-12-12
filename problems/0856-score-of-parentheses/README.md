# 856. Score of Parentheses

[LeetCode](https://leetcode.com/problems/score-of-parentheses/)

## 思路

用栈模拟：遇到 `(` 压入 0；遇到 `)` 弹出一个值 `v`，若 `v == 0` 则该对贡献 1，否则贡献 `2v`，把它累加到新的栈顶（栈空则作为最终结果）。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
