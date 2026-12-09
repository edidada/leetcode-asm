# 1441. Build an Array With Stack Operations

[LeetCode](https://leetcode.com/problems/build-an-array-with-stack-operations/)

## 思路

从 1 开始顺序入栈：等于当前目标值就只 Push 并前进目标指针，否则 Push 后立刻 Pop。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
