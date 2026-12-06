# 1849. Splitting a String Into Descending Consecutive Values

[LeetCode](https://leetcode.com/problems/splitting-a-string-into-descending-consecutive-values/)

## 思路

回溯枚举第一个数的结束位置。确定前一段的值 `prev` 后，下一段必须满足 `cur == prev - 1`，否则当前枚举不合法（继续延长只会让值更大，可以直接剪枝）。当恰好到达字符串末尾且已经拆出至少两段时返回成功。数值用 64 位无符号整数解析并做溢出检查。

## 复杂度

- 时间：O(2^n)，n 为字符串长度（n ≤ 20）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
