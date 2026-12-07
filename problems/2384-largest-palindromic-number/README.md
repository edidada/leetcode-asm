# 2384. Largest Palindromic Number

[LeetCode](https://leetcode.com/problems/largest-palindromic-number/)

## 思路

回文串由“左半部分 + 可选中间字符 + 左半部分的逆序”组成。为了让数值最大：

1. 统计每个数字出现的次数；
2. 从 9 到 0 依次取出成对的数字，按从大到小写入左半部分；
3. 取剩余出现奇数次的数字中最大的一个作为中间字符（也可以没有）；
4. 补上左半部分的逆序。

需要注意不能有前导零：当左半部分还是空的时候，跳过数字 0 的对子。如果最终没有任何成对数字和中间字符，答案就是 `"0"`。

## 复杂度

- 时间：O(n)
- 空间：O(1)（结果缓冲区除外）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
