# 3447. Assign Elements to Groups with Constraints（GAS 版）

[LeetCode](https://leetcode.com/problems/assign-elements-to-groups-with-constraints/)

## 思路

对每个元素值 `v`，从小到大枚举它的倍数 `m`。如果 `best[m]` 还没被赋值，就记录当前元素下标。因为元素按下标顺序处理，第一次覆盖到的就是能整除 `m` 的最小下标。

相同数值的元素只需处理一次，因此总体复杂度是调和级数级别。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(maxValue log maxValue + n)
- 空间：O(maxValue)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
