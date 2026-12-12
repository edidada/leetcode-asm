# 29. Divide Two Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-two-integers/)

## 思路

两个操作数取绝对值放进 64 位寄存器，`cur = b << 31` 后从 31 位移到 0 位做移位减法求商，最后按「符号异或」还原；只有正数结果才钳制到 `INT_MAX`。

## GAS 要点

- 符号位用 `movl %edi, %r8d` + `xorl %esi, %r8d` 取得，末尾 `testl %r8d, %r8d` + `js` 判断。
- 变量移位必须用 `%cl`：`shlq %cl, %rax`，循环计数直接用 `%ecx` 兼顾移位位数。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含随机对拍，与 NASM 版共用）
