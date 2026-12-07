# 2268. Minimum Number of Keypresses

[LeetCode](https://leetcode.com/problems/minimum-number-of-keypresses/)

## 思路

统计每个字母出现次数，并按次数从大到小排序。每个按键可以安排最多 9 个字母的
第一层、9 个字母的第二层，依此类推。出现次数最多的 9 个字母放在第一层，每个
只需按一次；接下来的 9 个需要按两次，等等。把频率乘以对应按键次数后求和。

## 复杂度

- 时间：O(|s| + 26²)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
