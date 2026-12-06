# 1560. Most Visited Sector in a Circular Track

[LeetCode](https://leetcode.com/problems/most-visited-sector-in-a-circular-track/)

## 思路

从第一个 round 开始，沿环形赛道依次走到每个 round 的终点，途中经过的每个扇区计数加一。最后找出计数最大的扇区，按编号升序返回。

## 复杂度

- 时间：O(m + n·m)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
