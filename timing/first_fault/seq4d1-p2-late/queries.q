// MISSION_NO_FAULT
A[] !failed
// MISSION_COMPLETES
E<> done
// EXCLUSIVE_TERMINAL
A[] !(done && failed)
// FAULT_REACHABLE
E<> failed
