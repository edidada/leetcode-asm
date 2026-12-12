# 1541. Minimum Insertions to Balance a Parentheses String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-insertions-to-balance-a-parentheses-string/)

## 思路

规则是"一个 `(` 对应两个 `)`"。顺序扫描并维护未配对的 `(` 数量 `open` 与插入次数 `need`：

- 遇到 `(`：`open++`；
- 遇到连续两个 `)`：若有 `open` 就配对消耗一个，否则插入一个 `(`；
- 遇到单个 `)`：先插入一个 `)` 凑成一对，若有 `open` 则消耗，否则再插入一个 `(`。

扫描结束后，每个剩余 `open` 还需补两个 `)`，故答案为 `need + 2 * open`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
