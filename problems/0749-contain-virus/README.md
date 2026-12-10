# 749. Contain Virus

[LeetCode](https://leetcode.com/problems/)

## 思路

逐日模拟：先 BFS 找出所有感染区域并统计各区域接壤的唯一空格数，选出威胁最大的区域建墙（墙数累加接壤空格数）并整体标为隔离；其余区域把接壤空格全部转为感染，重复直到无区域。邻居表预计算，避免内层重复取模。

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
