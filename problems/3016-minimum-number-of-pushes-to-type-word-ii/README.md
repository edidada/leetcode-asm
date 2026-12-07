# 3016. Minimum Number of Pushes to Type Word II

[LeetCode](https://leetcode.com/problems/minimum-number-of-pushes-to-type-word-ii/)

## 思路

统计每个字母的出现次数并降序排序。每个按键最多放 8 个字母：前 8 个字母按一次，接下来 8 个按两次，依此类推。把频次乘以对应代价求和即可。

## 复杂度

- 时间：O(n + 26^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
