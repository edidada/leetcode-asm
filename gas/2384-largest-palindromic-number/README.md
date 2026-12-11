# 2384. Largest Palindromic Number（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-palindromic-number/)

## 思路

回文串由“左半部分 + 可选中间字符 + 左半部分的逆序”组成。为了让数值最大：

1. 统计每个数字出现的次数；
2. 从 9 到 0 依次取出成对的数字，按从大到小写入左半部分；
3. 取剩余出现奇数次的数字中最大的一个作为中间字符（也可以没有）；
4. 补上左半部分的逆序。

需要注意不能有前导零：当左半部分还是空的时候，跳过数字 0 的对子。如果最终没有任何成对数字和中间字符，答案就是 `"0"`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（结果缓冲区除外）

