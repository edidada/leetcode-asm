# 2566. Maximum Difference by Remapping a Digit（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-by-remapping-a-digit/)

## 思路

把一个数字位 `d` 全部替换成另一个数字位 `r`（`r` 也可以等于 `d`）：

- 要得到最大值：从最高位开始找到第一个不是 `9` 的数字，把它全部替换为 `9`；
- 要得到最小值：从最高位开始找到第一个不是 `0` 的数字（即最高位），把它全部替换为 `0`；
- 若找不到可替换的数字，则该数本身就是极值。

最后返回最大值减最小值。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log num)
- 空间：O(log num)（栈上的数字缓冲区）

