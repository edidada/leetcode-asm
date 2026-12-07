# 2566. Maximum Difference by Remapping a Digit

[LeetCode](https://leetcode.com/problems/maximum-difference-by-remapping-a-digit/)

## 思路

把一个数字位 `d` 全部替换成另一个数字位 `r`（`r` 也可以等于 `d`）：

- 要得到最大值：从最高位开始找到第一个不是 `9` 的数字，把它全部替换为 `9`；
- 要得到最小值：从最高位开始找到第一个不是 `0` 的数字（即最高位），把它全部替换为 `0`；
- 若找不到可替换的数字，则该数本身就是极值。

最后返回最大值减最小值。

## 复杂度

- 时间：O(log num)
- 空间：O(log num)（栈上的数字缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
