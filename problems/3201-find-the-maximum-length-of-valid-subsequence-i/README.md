# 3201. Find the Maximum Length of Valid Subsequence I

[LeetCode](https://leetcode.com/problems/find-the-maximum-length-of-valid-subsequence-i/)

## 思路

合法子序列要求所有相邻元素之和的奇偶性相同。奇偶模式因此只能是：全偶、全奇、偶奇交替、奇偶交替。分别扫描统计四种模式能取得的最大长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
