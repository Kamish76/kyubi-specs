# Use Case Model

TITLE: Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities
TEAM: studio402

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Sign up, sign in, or sign out using Google Sign-In
    a. Manage privacy consent
    b. Show authentication error
B. Manage user accounts: View, edit, deactivate, and assign roles to accounts
    c. Assign user role
C. View zone pulse feed: Browse aggregated verified updates and sync nearby pings offline
    d. Sync offline SQLite ping cache
D. Create location-snapped ping: Post an expiring ping across core local categories
    e. Check nearby duplicate pings
    f. Confirm existing ping
E. Verify nearby pings: Receive on-device geofence alerts and cast 1-tap offline verifications
    g. Queue offline verification vote
    h. Reconcile vote and update ping status
F. Manage XP and widget cosmetics: Track Scout progression and unlock or purchase cosmetic packs
    i. Unlock cosmetic widget theme
    j. Purchase cosmetic widget pack
G. Manage Kyubi Plus subscription: Subscribe, renew, or cancel expanded offline zones and history
    k. Process subscription payment
H. Moderate pings and category rules: Flag pings, review flags, issue guideline hits, and configure TTLs
    l. Flag suspicious ping
    m. Review flags and issue guideline hits
    n. Configure category TTL rules
I. Access anonymized zone pulse API: Provision partner API keys and retrieve opted-in aggregated feeds
    o. Provision partner API key
    p. Fetch aggregated zone pulse feed

## Actors
1. Contributor
2. Guest
3. Administrator
4. Moderator
5. Google Sign-In Service
6. Payment Gateway
7. OS Geofencing Service
8. Partner Organization

## Generalizations

## Communications
1 -> {A, C, D, E, F, G, H}
2 -> C
8 -> I
A <- {3, 4, 5}
B <- 3
E <- 7
F <- 6
G <- 6
H <- {3, 4}
I <- 3

## Relationships
a <- A
b <- A
B -> c
d <- C
D -> e
f <- D
E -> {g, h}
i <- F
j <- F
G -> k
H -> m
l <- H
n <- H
I -> {o, p}

## Specifications
A:
- pre-condition: The user has an active Google account and internet connectivity.
- post-condition: The user is signed in with recorded consent preferences or signed out cleanly.
- exception: If Google Sign-In fails or is canceled, then show an authentication error on the sign-in screen.
B:
- pre-condition: The administrator is signed in to the web console.
- post-condition: The target user account status or assigned role is updated.
- exception: If the target account is invalid or unauthorized, then show an account update error on the user management page.
C:
- pre-condition: The user opens the mobile app or web portal.
- post-condition: The verified public zone pulse feed is displayed and nearby pings are cached for authenticated mobile users.
- exception: If the device has no internet connection, then show cached pings or an offline notice on the feed screen.
D:
- pre-condition: The contributor is signed in, has no active posting cooldown, and grants location access.
- post-condition: A coarse zone-snapped expiring ping is saved and synced, or an existing nearby ping is confirmed.
- exception: If the contributor has an active posting cooldown, then show a cooldown notice on the ping creation screen.
E:
- pre-condition: The contributor has synced nearby pings and enabled OS geofencing notifications.
- post-condition: The contributor vote is queued locally and reconciled to update ping verification or expiry status.
- exception: If the vote is a duplicate, a self-vote, or queued after ping expiry, then show a rejection notice on the alert status view.
F:
- pre-condition: The contributor is signed in to the mobile app.
- post-condition: The contributor views personal Scout XP progress and applies an unlocked or purchased cosmetic widget theme.
- exception: If a cosmetic pack payment fails, then show a payment failure message on the cosmetics screen.
G:
- pre-condition: The contributor is signed in and selects a supported payment channel.
- post-condition: The Kyubi Plus subscription status is updated and expanded offline zones and history are enabled or revoked.
- exception: If the payment gateway declines the transaction, then show a billing error on the subscription screen.
H:
- pre-condition: A contributor flags a ping, or an authorized moderator or administrator signs in to the web console.
- post-condition: Flagged pings are reviewed with private guideline hits recorded or category expiry rules are updated.
- exception: If the moderation action or TTL value is invalid, then show a validation error on the moderation console.
I:
- pre-condition: The administrator registers a partner organization and issues an API key.
- post-condition: The partner organization receives anonymized threshold-aggregated zone pulse data from opted-in contributions only.
- exception: If the API key is missing, revoked, or unauthorized, then show an access denied error on the API response.

## Basic flow
A:
1. The contributor opens the app and taps "Sign in with Google". -> Google Sign-In prompts account selection.
2. The contributor selects an account. -> {"The Google Sign-In Service verifies the account.", "A user session is created."}
3. The contributor reviews the privacy notice and sets the opt-in consent toggle. -> {"The consent preference is saved.", "The home feed loads."}
B:
1. The administrator opens the user management page. -> The system loads the list of user accounts and roles.
2. The administrator selects an account and updates its role or active status. -> {"The system validates the change.", "The updated account record is saved."}
C:
1. The user opens the public zone pulse feed. -> The system displays verified aggregated local zone updates.
2. The authenticated contributor connects to the internet on mobile. -> {"The system fetches active nearby pings.", "The local SQLite cache updates for offline use."}
D:
1. The contributor selects a ping category and coarse road or zone anchor. -> The system checks for active same-category pings within 150 meters.
2. The contributor submits the ping when no duplicate exists, or confirms a matching ping. -> {"The system saves the time-limited ping or confirmation.", "The updated ping appears in the zone feed."}
E:
1. The OS Geofencing Service detects entry into a cached ping zone. -> The app triggers a local proximity notification and updates the home-screen widget.
2. The contributor taps Legit or Gone on the notification or widget. -> The app queues the vote locally with a timestamp.
3. The device regains internet connectivity. -> {"The system reconciles the vote if queued before expiry.", "The system marks the ping Verified at 3 Legit votes or expires it early at 3 Gone votes."}
F:
1. The contributor opens the Scout profile and cosmetics screen. -> The system displays personal non-convertible XP, Scout rank, and available widget themes.
2. The contributor selects an unlocked theme or initiates a cosmetic pack purchase via the Payment Gateway. -> {"The Payment Gateway confirms any purchase.", "The selected cosmetic theme is applied to the widget."}
G:
1. The contributor opens the Kyubi Plus subscription screen and chooses a plan action. -> The system displays plan details and GCash, Maya, or Google Play payment options.
2. The contributor authorizes the subscription through the Payment Gateway. -> {"The Payment Gateway confirms billing.", "The system enables expanded offline alert zones and extended verified ping history."}
H:
1. The contributor flags an inaccurate or abusive ping. -> The system adds the ping to the web moderation queue.
2. The moderator reviews the flagged ping and hides it or issues a private community-guideline hit. -> {"The system records the hit.", "The system applies a temporary posting cooldown when active hits reach the threshold."}
3. The administrator updates category expiry durations in the web console. -> The system saves the new category TTL rules for subsequent pings.
I:
1. The administrator creates and activates an API key for a partner organization in the web console. -> The system stores the hashed partner credential.
2. The partner organization sends an authenticated request to the Zone Pulse API. -> {"The system verifies the API key.", "The system returns anonymized threshold-aggregated zone pulse data from opted-in users only."}
```
