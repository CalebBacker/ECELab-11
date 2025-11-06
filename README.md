# Sequential Circuits: Latches

In this lab, you’ve learned about edge sensitive circuits and explored some of the power therein.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

### What is different between edge and level sensitive circuits?
Level sensitive circuits stay open and change as long as the 'store' value is on. Edge sensitive circuits are like a snapshot, only storing the data at the moment the store value changes.
### Why is it important to declare initial state?
When the FGPA is programmed it doesn't know the state of any of the previous pieces of memory. Giving each block an initial state fixes that.
### What do edge sensitive circuits let us build?
Edge sensitive circuits let us build synchronous systems that are timing dependent, such systems include digital counters, and memory cells. They are more predictable than level systems because they react to the rising or falling of the signal rather than a level state.
