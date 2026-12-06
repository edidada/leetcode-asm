# 2191. Sort the Jumbled Numbers

[LeetCode](https://leetcode.com/problems/sort-the-jumbled-numbers/)

## 思路

先用 `mapping` 把每个数字逐位转换成映射值，映射值可能超过 32 位，因此用 64 位保存。然后对下标数组做稳定归并排序：比较时使用映射值，映射值相同时保留下标原有的先后顺序。最后按下标顺序输出原数组。

## 复杂度

- 时间：O(n * 位数 + n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
