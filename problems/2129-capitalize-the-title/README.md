# 2129. Capitalize the Title

[LeetCode](https://leetcode.com/problems/capitalize-the-title/)

## 思路

原地按空格切分单词。单词长度不超过 2 时全部转小写；长度大于 2 时把首字母转大写、其余字母转小写。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
