# 386. Lexicographical Numbers

[LeetCode](https://leetcode.com/problems/lexicographical-numbers/)

## 思路

字典序即十进制前缀树的先序遍历：从 1 到 9 依次深入，先输出 k，再递归尝试 `k*10 ... k*10+9`，超过 n 即回溯。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
