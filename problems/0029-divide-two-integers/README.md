# 29. Divide Two Integers

[LeetCode](https://leetcode.com/problems/divide-two-integers/)

## 思路

不允许用乘除，所以用「移位减法」：先把两个操作数取绝对值放进 64 位寄存器（`INT_MIN` 取绝对值也不会溢出），然后令 `cur = b << 31`，从 31 位移到 0 位，只要余数 `>= cur` 就减掉 `cur` 并把商的对应位置 1。

符号用两个操作数异或后的符号位决定；只有正数结果才需要钳制到 `INT_MAX`（对应 `INT_MIN / -1`），负数结果最大到 `-2^31` 正好合法。

## 复杂度

- 时间：O(1)（固定 32 轮）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含 3000 组随机与 C 整数除法对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
