# LeetCode in Swift

My daily LeetCode journey in Swift, working toward iOS and software engineer roles. Every solution has a short note on the approach and the time and space cost.

## How the repo is organized

One folder per topic: arrays, hash maps, strings, and more to come. One Swift file per problem, named after it, like two-sum.swift. Each file starts with a comment holding the problem link, my approach, and the complexity.

## Problems solved

| Date | Problem | Topic | Difficulty |
| --- | --- | --- | --- |
| 2026-12-21 | Two Sum | Hash map | Easy |
| 2026-12-21 | Contains Duplicate | Hash map | Easy |
| 2026-12-21 | Valid Anagram | Strings | Easy |
| 2026-12-22 | Best Time to Buy and Sell Stock | Arrays | Easy |
| 2026-12-22 | Longest Substring Without Repeating Characters | Strings / Sliding Window | Medium |
| 2026-12-22 | Reverse Linked List | Linked List | Easy |

## What I learned

This section tracks the DSA concepts, problem-solving patterns, and techniques I learn each day rather than simply listing the problems I solve.

### 2026-12-21

- **Hash maps:** The key of a dictionary is what I look up by. The value is what I need back.
- **Sets:** A set is a good fit when I only need to know whether I have seen something.
- **Problem solving:** Tracing an example by hand catches bugs before I run the code.

### 2026-12-22

- **One-pass algorithms:** Tracking the minimum value seen so far helps calculate the maximum possible profit without revisiting previous elements.
- **Sliding window:** Maintaining a valid window and adjusting its boundaries when duplicates appear helps solve substring problems efficiently.
- **Linked list pointers:** Reversing a linked list requires careful pointer manipulation. Save the next node before changing the current node's direction so the remaining list is not lost.
- **In-place algorithms:** Modifying existing node connections instead of creating another linked list allows reversal with constant extra space.

## Next up

Merge Intervals, Number of Islands, LRU Cache.