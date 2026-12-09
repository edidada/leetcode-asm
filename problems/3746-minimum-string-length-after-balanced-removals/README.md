# 3746. Minimum String Length After Balanced Removals

[LeetCode](https://leetcode.com/problems/minimum-string-length-after-balanced-removals/)

## 思路

删除后字符串会拼合，只要还有两种字符就能继续配对删掉，因此最终只剩数量多的一方多出来的部分：答案是 `|count(a) - count(b)|`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
