# 1186. Maximum Subarray Sum with One Deletion（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-subarray-sum-with-one-deletion/)

## 思路

两个状态同时递推：

- `a`：还没删过元素、以当前位置结尾的最大子数组和；
- `b`：已经删掉一个元素、以当前位置结尾的最大子数组和。

转移：

- `a' = max(a + x, x)`（要么接上前面，要么从当前重新开始）
- `b' = max(b + x, a)`（要么继续带着「已删过一次」的状态，要么在当前元素处删掉它、接上之前的 `a`）

答案取所有出现过的 `a`、`b` 的最大值。全负数时也能正确返回最大单元素。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。