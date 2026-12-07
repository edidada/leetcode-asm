# 2391. Minimum Amount of Time to Collect Garbage

[LeetCode](https://leetcode.com/problems/minimum-amount-of-time-to-collect-garbage/)

## 思路

总时间由两部分组成：

1. 收集时间：每个垃圾字符都需要 1 分钟，与顺序无关；
2. 行驶时间：每种垃圾只需要走到它最后出现的那座房屋。

因此一次遍历即可：维护从 0 号房屋到当前房屋之前的累计行驶时间，遇到某种垃圾就更新它对应的“最后行驶距离”。最后把三类垃圾的行驶距离和所有字符数相加。

## 复杂度

- 时间：O(n + 总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
