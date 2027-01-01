# LeetCode in Swift

My daily LeetCode journey in Swift, working toward iOS and software engineer roles. Every solution includes a short explanation of the approach, along with its time and space complexity.

## How the repo is organized

One folder per topic: arrays, hash maps, strings, linked lists, and more to come. One Swift file per problem, named after the problem, like `two-sum.swift`.

Each file starts with a comment containing the problem link, approach, and time and space complexity.

## Problems solved

| Date | Problem | Topic | Difficulty |
|---|---|---|---|
| 2026-12-21 | Two Sum | Hash Map | Easy |
| 2026-12-21 | Contains Duplicate | Hash Map / Set | Easy |
| 2026-12-21 | Valid Anagram | Strings / Hash Map | Easy |
| 2026-12-22 | Best Time to Buy and Sell Stock | Arrays | Easy |
| 2026-12-22 | Longest Substring Without Repeating Characters | Strings / Sliding Window | Medium |
| 2026-12-22 | Reverse Linked List | Linked List | Easy |
| 2026-12-25 | Valid Parentheses | Stack | Easy |
| 2026-12-25 | Product of Array Except Self | Arrays / Prefix and Suffix | Medium |
| 2026-12-25 | Group Anagrams | Hash Map / Strings | Medium |
| 2026-12-26 | Add Two Numbers | Linked List | Medium |
| 2026-12-29 | Merge Sorted Array | Arrays / Two Pointers | Easy |
| 2027-01-01 | Palindrome Number | Math | Easy |

## What I learned

This section tracks the DSA concepts, problem-solving patterns, and techniques I learn each day rather than simply listing the problems I solve.

### 2026-12-21

- **Hash maps:** The key of a dictionary is what I look up by, while the value is what I need back.
- **Sets:** A set is useful when I only need to check whether an element has already been encountered.
- **Problem solving:** Tracing an example by hand helps identify logical errors before running the code.

### 2026-12-22

- **One-pass algorithms:** Tracking the minimum value seen so far helps calculate the maximum possible profit without revisiting previous elements.
- **Sliding window:** Maintaining a valid window and adjusting its boundaries when duplicates appear helps solve substring problems efficiently.
- **Linked list pointers:** Reversing a linked list requires careful pointer manipulation. Saving the next node before changing the current node's direction prevents losing the remaining list.
- **In-place algorithms:** Modifying existing node connections instead of creating another linked list allows reversal with constant extra space.

### 2026-12-25

- **Stacks:** The last bracket opened must be the first one closed, which makes a stack a natural fit. A Swift array works as a stack using `append` and `popLast`.
- **Prefix and suffix products:** Traversing from the left and right helps calculate the product of all other elements without using division.
- **Grouping by key:** Words that are anagrams share the same sorted characters, allowing the sorted word to serve as a dictionary key.

### 2026-12-26

- **Linked list arithmetic:** Adding numbers represented by linked lists involves processing digits individually and carrying values when their sum exceeds a single digit.
- **Carry propagation:** A carry must be maintained between iterations, including when one list is longer than the other or a final carry remains.

### 2026-12-29

- **Three-pointer technique:** Using three pointers allows two sorted arrays to be merged efficiently without creating another array.
- **Merging from the end:** Starting from the largest elements and filling `nums1` backwards prevents overwriting its original values.
- **In-place modification:** Using the available space in an existing array allows merging with constant auxiliary space.
- **Time complexity:** Taking advantage of the existing sorted order avoids sorting the entire merged array again, achieving O(m + n) time complexity.

### 2027-01-01

- **Digit manipulation:** `% 10` gets the last digit of a number and `/ 10` removes it.
- **Reversing a number:** Multiplying the result by 10 and adding each digit builds the number in reverse without converting it to a string.
- **Edge cases:** Negative numbers are not palindromes because of the minus sign.
- **Complexity:** The loop runs once per digit, giving O(log10 x) time and O(1) space.

## Next up

- Merge Intervals
- Number of Islands
- LRU Cache