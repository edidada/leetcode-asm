# 1276. Number of Burgers with No Waste of Ingredients（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-burgers-with-no-waste-of-ingredients/)

## 思路

设巨无霸汉堡 `jumbo` 个、小汉堡 `small` 个，则

- `jumbo + small = cheeseSlices`
- `4*jumbo + 2*small = tomatoSlices`

联立得 `jumbo = (tomatoSlices - 2*cheeseSlices) / 2`，`small = cheeseSlices - jumbo`。

因此有解当且仅当 `tomatoSlices - 2*cheeseSlices` 非负且为偶数，并且 `small >= 0`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
