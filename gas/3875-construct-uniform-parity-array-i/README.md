# 3875. Construct Uniform Parity Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-uniform-parity-array-i/)

## 思路

保留原值不改变奇偶性；与另一元素相减当且仅当两者奇偶不同时把结果变成奇数、相同时变成偶数。全偶取原值、全奇取原值，混合时让所有偶数元素减去某个奇数元素即可全奇，故非空数组恒可行。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
