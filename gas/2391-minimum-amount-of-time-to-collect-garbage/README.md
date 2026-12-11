# 2391. Minimum Amount of Time to Collect Garbage（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-amount-of-time-to-collect-garbage/)

## 思路

总时间由两部分组成：

1. 收集时间：每个垃圾字符都需要 1 分钟，与顺序无关；
2. 行驶时间：每种垃圾只需要走到它最后出现的那座房屋。

因此一次遍历即可：维护从 0 号房屋到当前房屋之前的累计行驶时间，遇到某种垃圾就更新它对应的“最后行驶距离”。最后把三类垃圾的行驶距离和所有字符数相加。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 总字符数)
- 空间：O(1)

