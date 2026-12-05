# 2960. Count Tested Devices After Test Operations

[LeetCode](https://leetcode.com/problems/count-tested-devices-after-test-operations/)

## 思路

每次测试后，后面所有设备的电量都会减 1。因此不需要真的修改数组，只需维护一个累计扣减量 `dec`：当前设备有效电量为 `battery[i] - dec`，若大于 0 则测试数加一，并让 `dec` 加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
