# WEBSITE_SPEC.md - Arena (Encrypted Tournament Platform)

> **NOTE:** This file is for the frontend developer. After the website is created, this file can be deleted from the repository.

## General Description

Arena is a tournament management platform with encrypted scores and results. Tournament scores and participant data remain private until decrypted.

## Website Structure

### Home Page (/)

**Header:**
- Logo "Arena" (click → home)
- Navigation:
  - "Tournaments" (click → /tournaments)
  - "Create Tournament" (click → /create-tournament)
  - "My Tournaments" (click → /my-tournaments)
  - "Results" (click → /results)
- "Connect Wallet" button

**Hero:**
- Title: "Private Tournament Platform"
- Subtitle: "Compete in tournaments with encrypted scores"
- Button "View Tournaments" (click → /tournaments)

**Features:**
- "Encrypted Scores" - scores stay private
- "Private Competition" - compete without revealing strategy
- "Confidential Results" - results computed privately
- "Fair Tournaments" - fair competition with privacy

### Page "Tournaments" (/tournaments)

**Tournament List:**
- Cards for each tournament:
  - Tournament Name
  - Game/Event Type
  - Participants Count (encrypted)
  - Prize Pool (encrypted, shown as "***")
  - Status (Registration, Active, Completed)
  - Start Date
  - Button "View Details"
  - Button "Join" (if registration open)

**Filters:**
- By Status
- By Game Type
- By Prize Pool (encrypted range)
- Search bar

### Page "Create Tournament" (/create-tournament)

**Form:**
- Field "Tournament Name" (text)
- Field "Game Type" (dropdown)
- Field "Description" (textarea)
- Field "Max Participants" (number)
- Field "Entry Fee" (number, in ETH/USDC, will be encrypted)
- Field "Prize Pool" (number, will be encrypted)
- Field "Start Date" (date/time picker)
- Field "Duration" (hours)
- Button "Create Tournament"
  - On click: creates tournament with encrypted parameters
  - Shows "Tournament created successfully"
  - Redirects to /tournaments

### Page "Join Tournament" (/join/[tournamentId])

**Tournament Info:**
- Tournament details
- Entry fee (encrypted, shown as "***")
- Prize pool (encrypted)
- Current participants (encrypted count)
- Button "Encrypt & Join"
  - On click: encrypts entry fee and joins
  - Shows "Joined successfully"

### Page "My Tournaments" (/my-tournaments)

**Tabs:**
- "Participating" (tournaments you're in)
- "Created" (tournaments you created)
- "Completed" (finished tournaments)

**Tab "Participating":**
- List of active tournaments
- Your score (encrypted, button "Decrypt")
- Rank (encrypted)
- Button "Submit Score"
- Button "View Leaderboard"

**Tab "Created":**
- Tournaments you created
- Participants (encrypted count)
- Prize pool (encrypted, button "Decrypt")
- Button "Start Tournament"
- Button "Close Tournament"
- Button "View Results"

### Page "Submit Score" (/submit-score/[tournamentId])

**Score Submission:**
- Tournament info
- Field "Score" (number, will be encrypted)
- Field "Proof" (file upload, optional)
- Button "Encrypt & Submit Score"
  - On click: encrypts score and submits
  - Shows "Score submitted successfully"

### Page "Results" (/results/[tournamentId])

**Tournament Results:**
- Tournament name
- Final rankings (encrypted scores, shown as "***")
- Prize distribution (encrypted)
- Button "Decrypt Results" - decrypt all scores (tournament creator only)
- Leaderboard (after decryption)

## Common UI Elements

### Modals

**Modal "Tournament Details":**
- Full tournament information
- Encrypted fields shown as "***"
- Button "Join"
- Button "View Results"
- Button "Close"

**Modal "Decrypt Score":**
- Warning: "Decrypting will reveal your score. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"

**Modal "Decrypt Results":**
- Warning: "Decrypting will reveal all scores. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"

### Notifications

- "Tournament created successfully" (green)
- "Joined tournament successfully" (green)
- "Score submitted successfully" (green)
- "Tournament completed" (info)

### Loading

- "Encrypting score..."
- "Submitting score..."
- "Joining tournament..."
- "Decrypting results..."

## Navigation

- `/` - Home
- `/tournaments` - Browse tournaments
- `/create-tournament` - Create tournament
- `/join/[id]` - Join tournament
- `/my-tournaments` - My tournaments
- `/submit-score/[id]` - Submit score
- `/results/[id]` - Tournament results

## Design

- Gaming/tournament theme
- Competitive, dynamic design
- Leaderboards and rankings
- Encrypted data as "***"
- Responsive design

## Technical Requirements

- Web3 wallet integration
- Zama FHEVM for score encryption
- Display encrypted data as "***"
- Tournament management
- Score submission
- Leaderboard system
- Decryption on authorized request

