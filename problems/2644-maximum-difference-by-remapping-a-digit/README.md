# 2644. Maximum Difference by Remapping a Digit

[LeetCode](https://leetcode.com/problems/maximum-difference-by-remapping-a-digit/)

## 思路

最大数：把第一个非 9 的数字全改成 9；最小数：把首位数字全改成 0。

## 复杂度

- 时间：O(d)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
