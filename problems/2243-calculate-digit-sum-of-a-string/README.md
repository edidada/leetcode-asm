# 2243. Calculate Digit Sum of a String

[LeetCode](https://leetcode.com/problems/calculate-digit-sum-of-a-string/)

## 思路

把当前字符串按每 `k` 个字符分组（最后一组可以不足 `k` 个），对每组内的数字求和，再把每个和转成十进制按组顺序拼接。重复该过程直到字符串长度不超过 `k`。实现中用两个静态缓冲区轮换保存当前串和下一轮串。

## 复杂度

- 时间：O(n × 迭代次数)，每次长度至少减少 1
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
