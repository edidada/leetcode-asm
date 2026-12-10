# 1079. Letter Tile Possibilities

[LeetCode](https://leetcode.com/problems/letter-tile-possibilities/)

## 思路

先统计每个字母出现了几次，然后做回溯：

- 对每个还有剩余的字母，取一张放在当前这一位；
- 每取一张就构成一个新的合法序列（长度可以是 1 到 n），所以结果 +1；
- 再递归往后接，回来后把这张牌还回去。

相同的字母由计数天然去重，不会产生重复序列。

## 复杂度

- 时间：O(n · 2^n) 量级（n ≤ 7）
- 空间：O(n) 递归栈

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。