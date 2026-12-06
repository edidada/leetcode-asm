# 1888. Minimum Number of Flips to Make the Binary String Alternating

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-make-the-binary-string-alternating/)

## 思路

题目允许任意次旋转，因此最终字符串可以看作原字符串循环移位后的一段。
把字符串复制一份接在末尾，枚举所有长度为 `n` 的窗口，每个窗口对应一种旋转。

固定一种交替模式（偶数位为 `0`、奇数位为 `1`），用滑动窗口维护窗口内的错位数
`mism`。另一种交替模式恰好是它的补，错位数为 `n - mism`。因此该窗口需要的翻转
次数为 `min(mism, n - mism)`。对所有窗口取最小值即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
