# 3875. Construct Uniform Parity Array I

[LeetCode](https://leetcode.com/problems/construct-uniform-parity-array-i/)

## 思路

保留原值不改变奇偶性；与另一元素相减当且仅当两者奇偶不同时把结果变成奇数、相同时变成偶数。全偶取原值、全奇取原值，混合时让所有偶数元素减去某个奇数元素即可全奇，故非空数组恒可行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
