# 2960. Count Tested Devices After Test Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/count-tested-devices-after-test-operations/)

## 思路

每次测试后，后面所有设备的电量都会减 1。因此不需要真的修改数组，只需维护一个累计扣减量 `dec`：当前设备有效电量为 `battery[i] - dec`，若大于 0 则测试数加一，并让 `dec` 加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

