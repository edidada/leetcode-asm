# 1191. K-Concatenation Maximum Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/k-concatenation-maximum-sum/)

## 思路

把 `arr` 重复 k 次后求最大子段和。

- `sum`：单份数组的总和；
- `best1`：单份数组的最大子段和（允许空段，所以至少为 0）；
- `best2`：两份拼接（长度不超过 2n）的最大子段和。

结论：

- `k == 1`：答案 `best1`；
- `k >= 2`：如果 `sum > 0`，中间那些完整的份都值得吃下，答案 `best2 + (k-2)·sum`；否则多吃只会变差，答案 `best2`。

结果对 `10^9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。