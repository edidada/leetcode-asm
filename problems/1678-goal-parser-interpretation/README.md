# 1678. Goal Parser Interpretation

[LeetCode](https://leetcode.com/problems/goal-parser-interpretation/)

## 思路

从左到右解析命令字符串：遇到 `'G'` 输出 `G`；遇到 `"()"` 输出 `o` 并跳过两个字符；遇到 `"(al)"` 输出 `al` 并跳过四个字符。结果写入静态缓冲区并补 `'\0'`。

## 复杂度

- 时间：O(n)
- 空间：O(n)（固定大小的输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
