# 3937. Minimum Operations to Make Array Modulo Alternating I

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-modulo-alternating-i/)

## 思路

对每个候选余数 `t` 与每个元素算环形距离 `min(d, k-d)`，按奇偶下标分别累加成两张代价表；最后枚举互不相同的 `x`、`y` 取最小和。

## 复杂度

- 时间：O(nk + k^2)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
