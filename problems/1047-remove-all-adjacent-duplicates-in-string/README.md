# 1047. Remove All Adjacent Duplicates In String

[LeetCode](https://leetcode.com/problems/remove-all-adjacent-duplicates-in-string/)

## 思路

用结果缓冲区当栈：与栈顶相同就弹出，否则压栈；最后补零返回。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
