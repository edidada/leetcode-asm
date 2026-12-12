# 61. Rotate List

[LeetCode](https://leetcode.com/problems/rotate-list/)

## 思路

先求长度 len，k %= len（为 0 直接返回），把尾结点接到头成环，再走 len-k-1 步到新尾，断链返回新头。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
