# 60. Permutation Sequence

[LeetCode](https://leetcode.com/problems/permutation-sequence/)

## 思路

阶乘制定位：第 pos 位每块大小是（剩余数字数-1）的阶乘，用 (k-1)/块 得到该位在剩余数字里的名次，k 更新为 (k-1)%块+1，再从可用数字里取第 idx 个。

## 复杂度

- 时间 O(n²)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
