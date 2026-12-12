# Project Estimation (IFPUG-FPA)

TITLE: Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities
TEAM: studio402

## Estimate

```
# Project Estimation (Target)
Kyubi

## Data List
Data Group,Function Code,DET,RET
Accounts,ILF,12,3
Categories,ILF,9,1
Zone Anchors,ILF,7,1
Pings,ILF,16,2
Ping Votes,ILF,6,1
Widget Cosmetics,ILF,9,2
Subscriptions,ILF,10,2
Ping Flags,ILF,8,1
Guideline Hits,ILF,8,1
Partner API Keys,ILF,7,1
Google Account Profiles,EIF,4,1
Payment Transactions,EIF,5,1
Geofence Events,EIF,5,1

## Process List
Process,Function Code,DET,FTR
Authenticate user,EI,7,2
Authenticate user: Manage privacy consent,EI,4,1
Authenticate user: Show authentication error,EQ,3,1
Manage user accounts,EI,9,1
Manage user accounts: Assign user role,EI,4,1
View zone pulse feed,EO,11,3
View zone pulse feed: Sync offline SQLite ping cache,EI,12,3
Create location-snapped ping,EI,10,4
Create location-snapped ping: Check nearby duplicate pings,EO,8,2
Create location-snapped ping: Confirm existing ping,EI,5,2
Verify nearby pings,EQ,9,3
Verify nearby pings: Queue offline verification vote,EI,6,2
Verify nearby pings: Reconcile vote and update ping status,EI,10,4
Manage XP and widget cosmetics,EQ,8,2
Manage XP and widget cosmetics: Unlock cosmetic widget theme,EI,6,2
Manage XP and widget cosmetics: Purchase cosmetic widget pack,EI,8,2
Manage Kyubi Plus subscription,EI,9,2
Manage Kyubi Plus subscription: Process subscription payment,EI,7,2
Moderate pings and category rules,EQ,11,4
Moderate pings and category rules: Flag suspicious ping,EI,6,2
Moderate pings and category rules: Review flags and issue guideline hits,EI,10,4
Moderate pings and category rules: Configure category TTL rules,EI,8,1
Access anonymized zone pulse API,EQ,6,1
Access anonymized zone pulse API: Provision partner API key,EI,6,1
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,EO,10,5
```
