# Quick Start Guide

## Welcome! 👋
This repo is ready for you to start building frontend features with a client using a coding agent (like GitHub Copilot, Claude, etc.).

## What This Repo Does
- **Mock-first frontend development**: Build and demo UI/UX without waiting for backend
- **Feature-based architecture**: Each feature (auth, billing, llms) lives in its own folder
- **Client approval workflow**: Show working prototypes, get feedback, iterate quickly
- **Backend planning**: Document what backend APIs you'll need as you build frontend

---

## 🚀 Quick Setup (5 minutes)

### Prerequisites
- **Node.js 18+** (download from nodejs.org)
- **Python 3.11+** (download from python.org)
- **A coding agent** (GitHub Copilot, Claude Desktop, Cursor, etc.)

### Step 1: Install Frontend Dependencies
```bash
cd frontend
npm install
```

### Step 2: Start Frontend Development Server
```bash
npm run dev
```
Frontend will run at: **http://localhost:5173** (or similar - check terminal output)

### Step 3: Start Backend (Optional for now)
Open a **new terminal window**:
```bash
cd backend
pip install -r requirements.txt
python -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```
Backend health check: **http://localhost:8000/health**

---

## 🎯 Your Workflow with Client

### 1. **Discuss Feature with Client**
Example: "We need a login screen with email/password fields"

### 2. **Tell Your Coding Agent What to Build**
Open `CLAUDE.md` and share it with your coding agent (copy-paste or add to agent context).

Then prompt the agent:
```
Build a login component in the auth feature with:
- Email and password fields
- A login button
- Form validation
- Use mock data from mockAuth.json
```

### 3. **Agent Builds the Feature**
The agent will:
- Create/update components in `frontend/src/features/auth/components/`
- Add styles in `frontend/src/features/auth/styles/`
- Update mock data in `frontend/src/features/auth/data/mockAuth.json`
- Update the feature README with what it built and what backend APIs are needed

### 4. **Review with Client**
- Open browser to **http://localhost:5173/auth**
- Show the working UI
- Get feedback: "Make the button bigger", "Add a forgot password link", etc.

### 5. **Iterate**
Tell the agent to make changes based on feedback. Repeat until approved.

### 6. **Document Backend Needs**
The agent automatically updates `frontend/src/features/auth/README.md` with:
- Required API endpoints (e.g., `POST /auth/login`)
- Request/response shapes
- Database tables needed

---

## 📁 Project Structure Guide

```
frontend/src/features/
├── auth/              ← Login, registration, sessions
├── billing/           ← Invoices, subscriptions, payments  
└── llms/              ← AI prompts, completions, embeddings
```

Each feature has:
- `components/` - React components (UI elements)
- `styles/` - CSS files for that feature
- `data/` - Mock JSON data (simulates backend responses)
- `hooks/` - React hooks for data/logic
- `types/` - TypeScript-style type definitions
- `README.md` - Documentation (auto-updated by agent)

---

## 🤖 Working with Your Coding Agent

### Before You Start Each Session
1. **Share context**: Give the agent `CLAUDE.md` (the rules file)
2. **Point to the feature**: "We're working on the `billing` feature"
3. **Be specific**: Describe the UI, behavior, and data you need

### Example Prompts That Work Well

**Adding a new component:**
```
Create a subscription plan selector component in the billing feature.
Show 3 tiers (Starter, Pro, Enterprise) with pricing from mockBilling.json.
Add a "Select Plan" button for each tier.
```

**Updating existing UI:**
```
Update the auth login form to show an error message 
when email/password don't match mockAuth.json data.
```

**Creating a new feature:**
```
Create a new feature called 'dashboard' with:
- A welcome message showing the logged-in user name
- Three stat cards showing subscription status, API usage, and credits
- Use mock data for all values
```

### What the Agent Will Do Automatically
✅ Create proper folder structure  
✅ Keep code in the right feature folders  
✅ Update mock data files  
✅ Update feature README with backend requirements  
✅ Follow naming conventions  

### What the Agent Should AVOID
❌ Moving feature code to shared folders (unless you confirm)  
❌ Editing backend code (unless you explicitly ask)  
❌ Skipping mock data creation  
❌ Leaving README documentation stale  

---

## 📝 Mock Data First

### Why Mock Data?
- **Don't wait**: Build UI immediately without backend being ready
- **Realistic demos**: Show clients working features, not empty screens
- **Easy swaps**: Later, replace mock data with real API calls (minimal code changes)

### How It Works
1. Agent adds data to `frontend/src/features/<feature>/data/mock<Feature>.json`
2. Components read from mock files during development
3. When backend is ready, swap mock function with API call

Example:
```javascript
// During prototyping (mock):
import mockUsers from './data/mockAuth.json';
export const getUsers = () => mockUsers.users;

// Later (real API):
import axios from 'axios';
export const getUsers = () => axios.get('/api/auth/users');
```

---

## ✅ Feature Completion Checklist

Before calling a feature "done" for client review:
- [ ] UI components are built and look right in browser
- [ ] Mock data supports all UI states (loading, success, error, empty)
- [ ] Styles are in the feature `styles/` folder (not inline)
- [ ] Feature README is updated with:
  - [ ] Component list
  - [ ] User flows
  - [ ] Backend API requirements
- [ ] Client can view and interact with the feature at `http://localhost:5173/<feature>`

---

## 📤 Sharing with Client

### Option 1: Screen Share (Easiest)
1. Run `npm run dev` in the `frontend` folder
2. Open `http://localhost:5173` in your browser
3. Share your screen in Zoom/Teams/etc.
4. Walk through the features

### Option 2: Deploy Preview (Advanced)
Deploy to Vercel/Netlify for a live link (ask your dev team or agent for help).

### Option 3: Video Recording
1. Record a Loom/QuickTime walkthrough of the features
2. Share the video link

---

## 🆘 Troubleshooting

### Frontend won't start
```bash
cd frontend
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Port already in use
Kill the process on port 5173 (or 3000) and restart:
```bash
# Windows
netstat -ano | findstr :5173
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:5173 | xargs kill -9
```

### Changes not showing
- Hard refresh: `Ctrl+Shift+R` (Windows) or `Cmd+Shift+R` (Mac)
- Clear browser cache
- Restart dev server

---

## 📚 Key Files to Know

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Rules for coding agent (share this with agent) |
| `frontend/src/App.jsx` | Main app entry point, routing |
| `frontend/src/features/<feature>/README.md` | Feature documentation |
| `docs/PM_HANDOFF.md` | Context about this project |
| `readme.md` | Technical overview |

---

## 🎓 Learning Path

### Day 1: Setup & Explore
- Set up local environment
- Browse existing features (auth, billing, llms)
- Read one feature README to understand structure

### Day 2: First Feature Change
- Work with agent to modify an existing component
- See how mock data works
- Review updated README

### Day 3: Build New Component
- Add a new component to an existing feature
- Update styles and mock data
- Demo to a colleague (practice for client demo)

### Week 2: New Feature
- Create a brand new feature from scratch
- Build multiple components
- Prepare complete client demo

---

## 🎯 Success Metrics

You're doing great when:
- ✅ Client can see and interact with features in browser
- ✅ You get approval/feedback without backend being done
- ✅ Feature READMEs clearly document what backend APIs are needed
- ✅ You can iterate and demo changes in minutes, not days
- ✅ Handoff to developers is smooth (they know exactly what to build)

---

## 💡 Pro Tips

1. **Start small**: Build one component, demo it, get feedback, then expand
2. **Mock everything**: Users, data, errors, loading states - make it realistic
3. **Update docs as you go**: Don't save README updates for the end
4. **Version control**: Commit after each feature approval (use git)
5. **Show, don't tell**: Working UI > PowerPoint slides
6. **Ask the agent**: If stuck, ask your coding agent "How do I...?" with context from CLAUDE.md

---

## 🤝 Getting Help

- **Agent confused?** Re-share `CLAUDE.md` and be more specific about feature folder
- **Client wants major changes?** Talk to dev team before committing
- **Backend questions?** Document in feature README, discuss with backend team later
- **Stuck on setup?** Ask your dev team or check Node.js/Python installation

---

**Ready to start building? Run `npm run dev` and tell your agent what feature you want to work on!** 🚀
