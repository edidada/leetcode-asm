# 3614. Process String with Special Operations II

[LeetCode](https://leetcode.com/problems/process-string-with-special-operations-ii/)

## 思路

操作规则：

- 小写字母：追加到末尾；
- `'#'`：复制当前结果并接到末尾，长度翻倍；
- `'*'`：删除末尾字符；
- `'%'`：反转当前结果。

先从左到右只维护结果长度（题目保证最终长度不超过 `1e15`，使用 64 位），若 `k` 越界直接返回 `'.'`。

再从右往左逆向定位：

- 字母：长度减一，若 `k` 正好是末尾下标则返回该字母；
- `'#'`：长度减半，若 `k` 在后半段则减去半长度；
- `'*'`：逆操作是长度加一；
- `'%'`：`k = len - 1 - k`。

## 复杂度

- 时间：O(|s|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
