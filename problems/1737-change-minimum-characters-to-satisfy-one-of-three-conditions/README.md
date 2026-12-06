# 1737. Change Minimum Characters to Satisfy One of Three Conditions

[LeetCode](https://leetcode.com/problems/change-minimum-characters-to-satisfy-one-of-three-conditions/)

## 思路

统计两个字符串中 26 个字母的出现次数，然后分别计算三种条件的修改次数：

1. **a 的所有字符都小于 b 的所有字符**：枚举分界字母 `t`，把 `a` 中大于 `t` 的字符改小，把 `b` 中小于等于 `t` 的字符改大；
2. **b 的所有字符都小于 a 的所有字符**：与上一种对称；
3. **两个字符串都只包含同一个字母**：枚举目标字母 `c`，修改除 `c` 外的所有字符。

用前缀和可以在 O(26) 内枚举所有分界点，取三种条件的最小值。

## 复杂度

- 时间：O(n + m + 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
