# 1320. Minimum Distance to Type a Word Using Two Fingers（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-distance-to-type-a-word-using-two-fingers/)

## 思路

键盘是 6 列的字母表布局，字符 `c` 的坐标是 `(c/6, c%6)`，两键距离为曼哈顿距离。

状态 `dp[c]`：打完当前字符后，一只手指停在当前字符上，另一只停在编号 `c`（26 表示这只手还没用过）。初始 `dp[26] = 0`。

对下一个字符有两种选择：

- 用刚按完的那只手指继续：`ndp[c] = dp[c] + dist(prev, cur)`；
- 让另一只手指（位置 `c`）去按：`ndp[prev] = dp[c] + dist(c, cur)`（`c = 26` 时距离为 0）。

最后答案是 `min(dp)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(27 n)
- 空间：O(27)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
