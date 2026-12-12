# Project Estimation (COSMIC)

TITLE: Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities
TEAM: studio402

## Estimate

```
# Project Estimation (Target)
Kyubi

## Data List
Data Group
Accounts
Categories
Zone Anchors
Pings
Ping Votes
Widget Cosmetics
Subscriptions
Ping Flags
Guideline Hits
Partner API Keys
Google Account Profiles
Payment Transactions
Geofence Events

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Sign in with Google,Back-end,User submits Google Sign-In credential,Contributor
Authenticate user,Sign out user,Back-end,User taps Sign out,Contributor
Authenticate user: Manage privacy consent,View privacy consent preference,Front-end (Android),User opens privacy consent settings,Contributor
Authenticate user: Manage privacy consent,Update privacy consent toggle,Back-end,User toggles opt-in privacy consent,Contributor
Authenticate user: Show authentication error,Display authentication error,Front-end (Android),Google Sign-In returns failure or cancellation,Google Sign-In Service
Manage user accounts,View user accounts list,Front-end (Web),Administrator opens user management page,Administrator
Manage user accounts,Edit user account,Back-end,Administrator submits account edits,Administrator
Manage user accounts,Deactivate user account,Back-end,Administrator deactivates target account,Administrator
Manage user accounts: Assign user role,Update assigned user role,Back-end,Administrator submits new role for account,Administrator
View zone pulse feed,Browse public zone pulse feed,Front-end (Web),User opens public zone pulse feed,Guest
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Front-end (Android),Mobile device connects to internet,Contributor
Create location-snapped ping,Submit location-snapped ping,Back-end,Contributor submits new ping form,Contributor
Create location-snapped ping: Check nearby duplicate pings,Query nearby same-category pings,Back-end,Contributor selects ping category and zone anchor,Contributor
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Back-end,Contributor taps Legit on matching nearby ping,Contributor
Verify nearby pings,Trigger proximity alert and widget update,Front-end (Android),OS Geofencing Service detects zone entry,OS Geofencing Service
Verify nearby pings: Queue offline verification vote,Save offline verification vote locally,Front-end (Android),Contributor taps Legit or Gone while offline,Contributor
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Back-end,Device reconnects and uploads queued vote,Contributor
Manage XP and widget cosmetics,View Scout XP and cosmetics,Front-end (Android),Contributor opens Scout profile and cosmetics screen,Contributor
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Front-end (Android),Contributor selects unlocked widget theme,Contributor
Manage XP and widget cosmetics: Purchase cosmetic widget pack,Purchase cosmetic widget pack,Back-end,Contributor authorizes cosmetic pack payment,Payment Gateway
Manage Kyubi Plus subscription,View Kyubi Plus subscription status,Front-end (Android),Contributor opens Kyubi Plus subscription screen,Contributor
Manage Kyubi Plus subscription,Create Kyubi Plus subscription,Back-end,Contributor selects subscribe to Kyubi Plus,Contributor
Manage Kyubi Plus subscription,Renew Kyubi Plus subscription,Back-end,Contributor selects renew Kyubi Plus,Contributor
Manage Kyubi Plus subscription,Cancel Kyubi Plus subscription,Back-end,Contributor selects cancel Kyubi Plus,Contributor
Manage Kyubi Plus subscription: Process subscription payment,Confirm subscription billing payment,Back-end,Payment Gateway returns subscription billing result,Payment Gateway
Moderate pings and category rules,View moderation queue and rules,Front-end (Web),Moderator opens web moderation console,Moderator
Moderate pings and category rules: Flag suspicious ping,Submit ping flag report,Back-end,Contributor submits flag on suspicious ping,Contributor
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Back-end,Moderator submits review decision on flagged ping,Moderator
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Back-end,Moderator issues private guideline hit,Moderator
Moderate pings and category rules: Configure category TTL rules,View category TTL configurations,Front-end (Web),Administrator opens category TTL settings,Administrator
Moderate pings and category rules: Configure category TTL rules,Update category TTL rules,Back-end,Administrator saves category expiry duration,Administrator
Access anonymized zone pulse API,View partner API keys list,Front-end (Web),Administrator opens partner API console,Administrator
Access anonymized zone pulse API: Provision partner API key,Create and activate partner API key,Back-end,Administrator creates API key for partner,Administrator
Access anonymized zone pulse API: Provision partner API key,Revoke partner API key,Back-end,Administrator revokes partner API key,Administrator
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Back-end,Partner Organization sends Zone Pulse API request,Partner Organization

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Sign in with Google,Entry,Google Account Profiles
Authenticate user,Sign in with Google,Read,Accounts
Authenticate user,Sign in with Google,Write,Accounts
Authenticate user,Sign in with Google,Exit,Accounts
Authenticate user,Sign out user,Entry,Accounts
Authenticate user,Sign out user,Write,Accounts
Authenticate user,Sign out user,Exit,Accounts
Authenticate user: Manage privacy consent,View privacy consent preference,Entry,Accounts
Authenticate user: Manage privacy consent,View privacy consent preference,Read,Accounts
Authenticate user: Manage privacy consent,View privacy consent preference,Exit,Accounts
Authenticate user: Manage privacy consent,Update privacy consent toggle,Entry,Accounts
Authenticate user: Manage privacy consent,Update privacy consent toggle,Read,Accounts
Authenticate user: Manage privacy consent,Update privacy consent toggle,Write,Accounts
Authenticate user: Manage privacy consent,Update privacy consent toggle,Exit,Accounts
Authenticate user: Show authentication error,Display authentication error,Entry,Google Account Profiles
Authenticate user: Show authentication error,Display authentication error,Exit,Google Account Profiles
Manage user accounts,View user accounts list,Entry,Accounts
Manage user accounts,View user accounts list,Read,Accounts
Manage user accounts,View user accounts list,Exit,Accounts
Manage user accounts,Edit user account,Entry,Accounts
Manage user accounts,Edit user account,Read,Accounts
Manage user accounts,Edit user account,Write,Accounts
Manage user accounts,Edit user account,Exit,Accounts
Manage user accounts,Deactivate user account,Entry,Accounts
Manage user accounts,Deactivate user account,Read,Accounts
Manage user accounts,Deactivate user account,Write,Accounts
Manage user accounts,Deactivate user account,Exit,Accounts
Manage user accounts: Assign user role,Update assigned user role,Entry,Accounts
Manage user accounts: Assign user role,Update assigned user role,Read,Accounts
Manage user accounts: Assign user role,Update assigned user role,Write,Accounts
Manage user accounts: Assign user role,Update assigned user role,Exit,Accounts
View zone pulse feed,Browse public zone pulse feed,Entry,Zone Anchors
View zone pulse feed,Browse public zone pulse feed,Read,Zone Anchors
View zone pulse feed,Browse public zone pulse feed,Read,Categories
View zone pulse feed,Browse public zone pulse feed,Read,Pings
View zone pulse feed,Browse public zone pulse feed,Exit,Pings
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Entry,Zone Anchors
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Read,Zone Anchors
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Read,Categories
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Read,Pings
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Write,Pings
View zone pulse feed: Sync offline SQLite ping cache,Synchronize nearby pings to SQLite,Exit,Pings
Create location-snapped ping,Submit location-snapped ping,Entry,Pings
Create location-snapped ping,Submit location-snapped ping,Read,Accounts
Create location-snapped ping,Submit location-snapped ping,Read,Categories
Create location-snapped ping,Submit location-snapped ping,Read,Zone Anchors
Create location-snapped ping,Submit location-snapped ping,Write,Pings
Create location-snapped ping,Submit location-snapped ping,Exit,Pings
Create location-snapped ping: Check nearby duplicate pings,Query nearby same-category pings,Entry,Pings
Create location-snapped ping: Check nearby duplicate pings,Query nearby same-category pings,Read,Categories
Create location-snapped ping: Check nearby duplicate pings,Query nearby same-category pings,Read,Pings
Create location-snapped ping: Check nearby duplicate pings,Query nearby same-category pings,Exit,Pings
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Entry,Ping Votes
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Read,Pings
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Write,Ping Votes
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Write,Pings
Create location-snapped ping: Confirm existing ping,Submit confirmation on duplicate ping,Exit,Pings
Verify nearby pings,Trigger proximity alert and widget update,Entry,Geofence Events
Verify nearby pings,Trigger proximity alert and widget update,Read,Pings
Verify nearby pings,Trigger proximity alert and widget update,Read,Categories
Verify nearby pings,Trigger proximity alert and widget update,Exit,Pings
Verify nearby pings: Queue offline verification vote,Save offline verification vote locally,Entry,Ping Votes
Verify nearby pings: Queue offline verification vote,Save offline verification vote locally,Read,Pings
Verify nearby pings: Queue offline verification vote,Save offline verification vote locally,Write,Ping Votes
Verify nearby pings: Queue offline verification vote,Save offline verification vote locally,Exit,Ping Votes
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Entry,Ping Votes
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Read,Pings
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Read,Ping Votes
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Read,Categories
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Read,Accounts
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Write,Ping Votes
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Write,Pings
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Write,Accounts
Verify nearby pings: Reconcile vote and update ping status,Reconcile queued vote and update status,Exit,Pings
Manage XP and widget cosmetics,View Scout XP and cosmetics,Entry,Accounts
Manage XP and widget cosmetics,View Scout XP and cosmetics,Read,Accounts
Manage XP and widget cosmetics,View Scout XP and cosmetics,Read,Widget Cosmetics
Manage XP and widget cosmetics,View Scout XP and cosmetics,Exit,Accounts
Manage XP and widget cosmetics,View Scout XP and cosmetics,Exit,Widget Cosmetics
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Entry,Widget Cosmetics
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Read,Accounts
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Read,Widget Cosmetics
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Write,Widget Cosmetics
Manage XP and widget cosmetics: Unlock cosmetic widget theme,Unlock and equip cosmetic theme,Exit,Widget Cosmetics
Manage XP and widget cosmetics: Purchase cosmetic widget pack,Purchase cosmetic widget pack,Entry,Payment Transactions
Manage XP and widget cosmetics: Purchase cosmetic widget pack,Purchase cosmetic widget pack,Read,Widget Cosmetics
Manage XP and widget cosmetics: Purchase cosmetic widget pack,Purchase cosmetic widget pack,Write,Widget Cosmetics
Manage XP and widget cosmetics: Purchase cosmetic widget pack,Purchase cosmetic widget pack,Exit,Widget Cosmetics
Manage Kyubi Plus subscription,View Kyubi Plus subscription status,Entry,Subscriptions
Manage Kyubi Plus subscription,View Kyubi Plus subscription status,Read,Subscriptions
Manage Kyubi Plus subscription,View Kyubi Plus subscription status,Exit,Subscriptions
Manage Kyubi Plus subscription,Create Kyubi Plus subscription,Entry,Subscriptions
Manage Kyubi Plus subscription,Create Kyubi Plus subscription,Read,Accounts
Manage Kyubi Plus subscription,Create Kyubi Plus subscription,Write,Subscriptions
Manage Kyubi Plus subscription,Create Kyubi Plus subscription,Exit,Subscriptions
Manage Kyubi Plus subscription,Renew Kyubi Plus subscription,Entry,Subscriptions
Manage Kyubi Plus subscription,Renew Kyubi Plus subscription,Read,Subscriptions
Manage Kyubi Plus subscription,Renew Kyubi Plus subscription,Write,Subscriptions
Manage Kyubi Plus subscription,Renew Kyubi Plus subscription,Exit,Subscriptions
Manage Kyubi Plus subscription,Cancel Kyubi Plus subscription,Entry,Subscriptions
Manage Kyubi Plus subscription,Cancel Kyubi Plus subscription,Read,Subscriptions
Manage Kyubi Plus subscription,Cancel Kyubi Plus subscription,Write,Subscriptions
Manage Kyubi Plus subscription,Cancel Kyubi Plus subscription,Exit,Subscriptions
Manage Kyubi Plus subscription: Process subscription payment,Confirm subscription billing payment,Entry,Payment Transactions
Manage Kyubi Plus subscription: Process subscription payment,Confirm subscription billing payment,Read,Subscriptions
Manage Kyubi Plus subscription: Process subscription payment,Confirm subscription billing payment,Write,Subscriptions
Manage Kyubi Plus subscription: Process subscription payment,Confirm subscription billing payment,Exit,Subscriptions
Moderate pings and category rules,View moderation queue and rules,Entry,Ping Flags
Moderate pings and category rules,View moderation queue and rules,Read,Ping Flags
Moderate pings and category rules,View moderation queue and rules,Read,Pings
Moderate pings and category rules,View moderation queue and rules,Read,Guideline Hits
Moderate pings and category rules,View moderation queue and rules,Read,Categories
Moderate pings and category rules,View moderation queue and rules,Exit,Ping Flags
Moderate pings and category rules: Flag suspicious ping,Submit ping flag report,Entry,Ping Flags
Moderate pings and category rules: Flag suspicious ping,Submit ping flag report,Read,Pings
Moderate pings and category rules: Flag suspicious ping,Submit ping flag report,Write,Ping Flags
Moderate pings and category rules: Flag suspicious ping,Submit ping flag report,Exit,Ping Flags
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Entry,Ping Flags
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Read,Ping Flags
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Read,Pings
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Write,Ping Flags
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Write,Pings
Moderate pings and category rules: Review flags and issue guideline hits,Hide or resolve flagged ping,Exit,Ping Flags
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Entry,Guideline Hits
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Read,Guideline Hits
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Read,Accounts
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Write,Guideline Hits
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Write,Accounts
Moderate pings and category rules: Review flags and issue guideline hits,Issue community-guideline hit,Exit,Guideline Hits
Moderate pings and category rules: Configure category TTL rules,View category TTL configurations,Entry,Categories
Moderate pings and category rules: Configure category TTL rules,View category TTL configurations,Read,Categories
Moderate pings and category rules: Configure category TTL rules,View category TTL configurations,Exit,Categories
Moderate pings and category rules: Configure category TTL rules,Update category TTL rules,Entry,Categories
Moderate pings and category rules: Configure category TTL rules,Update category TTL rules,Read,Categories
Moderate pings and category rules: Configure category TTL rules,Update category TTL rules,Write,Categories
Moderate pings and category rules: Configure category TTL rules,Update category TTL rules,Exit,Categories
Access anonymized zone pulse API,View partner API keys list,Entry,Partner API Keys
Access anonymized zone pulse API,View partner API keys list,Read,Partner API Keys
Access anonymized zone pulse API,View partner API keys list,Exit,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Create and activate partner API key,Entry,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Create and activate partner API key,Write,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Create and activate partner API key,Exit,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Revoke partner API key,Entry,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Revoke partner API key,Read,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Revoke partner API key,Write,Partner API Keys
Access anonymized zone pulse API: Provision partner API key,Revoke partner API key,Exit,Partner API Keys
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Entry,Partner API Keys
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Read,Partner API Keys
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Read,Accounts
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Read,Zone Anchors
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Read,Categories
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Read,Pings
Access anonymized zone pulse API: Fetch aggregated zone pulse feed,Return opted-in aggregated zone pulse feed,Exit,Pings
```
