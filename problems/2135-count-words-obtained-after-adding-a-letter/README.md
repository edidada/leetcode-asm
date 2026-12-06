# 2135. Count Words Obtained After Adding a Letter

[LeetCode](https://leetcode.com/problems/count-words-obtained-after-adding-a-letter/)

## 思路

每个单词只关心出现过哪些字母，可以压缩成 26 位掩码。先把所有 `startWords` 的掩码插入哈希表（开放寻址）。对每个 `targetWords`，枚举删掉其中一个字母后的掩码，如果能在表中找到，就说明该目标词可以由某个起始词添加一个字母并重排得到。

## 复杂度

- 时间：O(总字母数 + |startWords| + 26 * |targetWords|)（期望）
- 空间：O(|startWords|)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
