# 3122. Minimum Number of Operations to Satisfy Conditions

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-satisfy-conditions/)

## 思路

最终每一列的所有格子必须相同，且相邻两列的数字不同。数字范围只有 0..9，
因此对每一列统计 0..9 的出现次数，把该列改成 v 的代价是 `m - freq[v]`。
随后做列间 DP：`dp[v]` 表示当前列取 v 时的最小操作数，转移时从上一列
所有不等于 v 的取值中取最小值。答案为最后一列 DP 的最小值。

## 复杂度

- 时间：O(mn + 100n)
- 空间：O(10)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
