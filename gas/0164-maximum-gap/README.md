# 164. Maximum Gap

[LeetCode](https://leetcode.com/problems/maximum-gap/)

## 思路

复制后 qsort，取相邻最大差

## 复杂度

- 时间 O(n log n)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
