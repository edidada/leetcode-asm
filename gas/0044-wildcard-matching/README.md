# 44. Wildcard Matching

[LeetCode](https://leetcode.com/problems/wildcard-matching/)

## 思路

两行滚动 DP：prev[j] 表示模式前 j 个字符匹配 s 前 i 个字符。首行只有连续 * 前缀为真；转移时 * 取 cur[j-1] || prev[j]，? 或字符相等取 prev[j-1]，否则为假，每行结束交换两行指针。

## 复杂度

- 时间 O(n·m)，空间 O(m)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
