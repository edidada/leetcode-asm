# 753. Cracking the Safe

[LeetCode](https://leetcode.com/problems/cracking-the-safe/)

## 思路

把 n-1 位数字当结点、n 位窗口当边，题目就是一串 de Bruijn 序列。用迭代版 Hierholzer 求欧拉回路：每个窗口只走一次，回溯时把入口数字记下来，最后反转即得回路的边序列，前面补 n 个 0。

## 复杂度

- 时间：O(k^n)
- 空间：O(k^n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。