# 1426. Counting Elements

[LeetCode](https://leetcode.com/problems/counting-elements/)

## 思路

用一个布尔数组标记 `arr` 中出现过的值，然后遍历 `arr`，若 `x+1` 也被标记过，则答案加一。

## 复杂度

- 时间：O(n + V)，V 为值域大小
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
