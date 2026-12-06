# 2047. Number of Valid Words in a Sentence

[LeetCode](https://leetcode.com/problems/number-of-valid-words-in-a-sentence/)

## 思路

按空格切出每个 token，逐个字符校验：

- 数字一律非法；
- 最多一个 `-`，且它左右都必须是小写字母（不能在词首或词尾）；
- 最多一个 `!`、`.`、`,`，且必须是 token 的最后一个字符；
- 其它字符必须是小写字母。

统计合法 token 的数量。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
