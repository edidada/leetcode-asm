# 455. Assign Cookies

[LeetCode](https://leetcode.com/problems/assign-cookies/)

## 思路

两个数组排序后双指针：饼干够大就配一个孩子，否则换更大的饼干。

## 复杂度

- 时间 O(n log n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
