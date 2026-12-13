# 556. Next Greater Element III

[LeetCode](https://leetcode.com/problems/next-greater-element-iii/)

## 思路

把 n 拆成十进制位，按“下一个排列”处理：从右往左找第一个 `d[i] < d[i+1]` 的位置，再从右往左找第一个大于 `d[i]` 的位与之交换，最后把 i 之后的位反转。拼回数值时用 64 位累加，超过 `INT_MAX` 返回 -1。

## 复杂度

- 时间：O(位数)
- 空间：O(位数)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
