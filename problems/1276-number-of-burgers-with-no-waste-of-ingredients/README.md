# 1276. Number of Burgers with No Waste of Ingredients

[LeetCode](https://leetcode.com/problems/number-of-burgers-with-no-waste-of-ingredients/)

## 思路

设巨无霸汉堡 `jumbo` 个、小汉堡 `small` 个，则

- `jumbo + small = cheeseSlices`
- `4*jumbo + 2*small = tomatoSlices`

联立得 `jumbo = (tomatoSlices - 2*cheeseSlices) / 2`，`small = cheeseSlices - jumbo`。

因此有解当且仅当 `tomatoSlices - 2*cheeseSlices` 非负且为偶数，并且 `small >= 0`。

## 复杂度

- 时间：O(1)
- 空间：O(1)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
