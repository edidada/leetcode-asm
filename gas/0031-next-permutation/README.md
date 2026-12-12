# 31. Next Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/next-permutation/)

## 思路

从右往左找第一个 `nums[i] < nums[i+1]`；找不到就整体反转；找到则再从右往左找第一个 `nums[j] > nums[i]`，交换后反转 `i+1` 到末尾。

## GAS 要点

- 全部用 64 位下标（`leaq -2(%rsi), %rcx`），避免 32 位下标参与寻址时的符号扩展问题。
- 「整体反转」与「反转后缀」共用同一段 `reverse` 循环，只改起始下标。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含多重集合全排列对拍，与 NASM 版共用）
