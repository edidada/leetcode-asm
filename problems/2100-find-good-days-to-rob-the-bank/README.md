# 2100. Find Good Days to Rob the Bank

[LeetCode](https://leetcode.com/problems/find-good-days-to-rob-the-bank/)

## 思路

定义：

- `pre[i]`：以 `i` 结尾、向前连续非递增的天数；
- `suf[i]`：从 `i` 开始、向后连续非递减的天数。

第 `i` 天可以打劫当且仅当 `pre[i] >= time` 且 `suf[i] >= time`。两次线性扫描预处理，再一次扫描收集答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
