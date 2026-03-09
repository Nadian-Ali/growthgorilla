# Contributing to GrowthGorilla

This guide is for PMs, designers, and developers working on frontend features.

## 🎯 Core Philosophy

1. **Mock-first development**: Build UI with mock data before backend is ready
2. **Feature isolation**: Keep domain logic in its own feature folder
3. **Documentation as code**: Update feature READMEs as you build
4. **Backend planning**: Document API requirements, don't block on implementation

---

## 🏗️ Architecture Rules

### Feature Folder Strictness

**Every feature MUST follow this structure:**

```
frontend/src/features/<feature>/
├── components/       ← React components (PascalCase.jsx)
├── styles/          ← Feature CSS files
├── data/            ← Mock JSON files (mock<Feature>.json)
├── hooks/           ← Custom hooks (use<Feature>.js)
├── types/           ← Type definitions (<feature>Types.js)
└── README.md        ← Feature documentation (REQUIRED)
```

**Hard Rules:**
- ✅ Feature components go in `features/<feature>/components/`
- ✅ Feature styles go in `features/<feature>/styles/`
- ✅ Feature mock data goes in `features/<feature>/data/`
- ❌ DO NOT put feature code in shared folders without confirmation
- ❌ DO NOT skip mock data creation
- ❌ DO NOT leave README documentation stale

### Shared vs Feature Folders

**Use shared folders ONLY for:**
- Components reused by 3+ features (e.g., Button, Modal, LoadingSpinner)
- Global styles (theme variables, CSS reset, global utilities)
- Cross-cutting hooks (e.g., useMediaQuery, useDebounce)

**When in doubt:** Start in the feature folder. Move to shared only when reuse is proven.

---

## 📝 Documentation Requirements

### Feature README Template

Every feature `README.md` MUST include:

```markdown
# <Feature Name>

## Feature Description
Brief description of the domain and purpose.

## Components
- List all components with one-line descriptions

## Hooks
- List all hooks with one-line descriptions

## Mock Data Files and Schema
- List JSON files and their structure

## Types/Interfaces
- List type files and key types

## User Flows
- Describe key user journeys in this feature

## Backend Requirements
### Endpoints
- `METHOD /path` - description

### Request/Response Shapes
- Document expected payloads

### Expected Tables and Fields
- List database entities needed
```

**Update README whenever:**
- You add/remove/rename a component
- You change mock data schema
- You add/modify user flows
- Backend API requirements change

---

## 🔄 Workflow with Coding Agent

### 1. Starting a New Feature

```bash
# Example: Creating a "dashboard" feature
```

**Prompt your coding agent:**
```
Create a new feature called "dashboard" following CLAUDE.md rules.
Include:
- Welcome message component showing logged-in user
- Three stat cards: subscription status, API usage, credits
- Mock data for all values
- Feature README with backend requirements
```

**Agent will create:**
```
frontend/src/features/dashboard/
├── components/
│   ├── DashboardWelcome.jsx
│   └── StatCard.jsx
├── styles/
│   └── dashboard.css
├── data/
│   └── mockDashboard.json
├── hooks/
│   └── useDashboard.js
├── types/
│   └── dashboardTypes.js
└── README.md
```

### 2. Modifying Existing Features

**Be specific about:**
- Which feature folder (`auth`, `billing`, etc.)
- Which component to modify
- What mock data you need
- Expected behavior

**Good prompt:**
```
In the auth feature, update LoginForm component to:
- Show validation errors for empty email/password
- Add a "Forgot Password?" link
- Update mockAuth.json to include error messages
```

**Bad prompt:**
```
Add login validation
(Too vague - which feature? Which component? What behavior?)
```

### 3. Working with Mock Data

**Always create realistic mock data:**
- Include success cases
- Include error cases
- Include empty states
- Include loading states

**Example - `mockAuth.json`:**
```json
{
  "users": [
    { "id": "u_001", "email": "demo@example.com", "full_name": "Demo User", "role": "admin" }
  ],
  "session": {
    "is_authenticated": false,
    "token": null
  },
  "errors": {
    "invalid_credentials": "Email or password is incorrect",
    "account_locked": "Account has been locked. Contact support."
  }
}
```

### 4. Replacing Mocks with Real APIs

**When backend is ready, swap in two places:**

**Before (mock):**
```javascript
// features/auth/hooks/useAuth.js
import mockAuth from '../data/mockAuth.json';

export const useAuth = () => {
  const login = (email, password) => {
    // Simulate API call
    return Promise.resolve(mockAuth.users[0]);
  };
  
  return { login };
};
```

**After (real API):**
```javascript
// features/auth/hooks/useAuth.js
import axios from 'axios';

export const useAuth = () => {
  const login = (email, password) => {
    return axios.post('/api/auth/login', { email, password });
  };
  
  return { login };
};
```

Component code stays the same! ✅

---

## 🚫 Common Mistakes to Avoid

### 1. Breaking Feature Boundaries
❌ **Wrong:**
```
frontend/src/components/LoginForm.jsx  
(auth component in shared folder)
```

✅ **Correct:**
```
frontend/src/features/auth/components/LoginForm.jsx
```

### 2. Inline Styles
❌ **Wrong:**
```jsx
<div style={{ padding: '20px', backgroundColor: '#f0f0f0' }}>
```

✅ **Correct:**
```jsx
// features/auth/styles/auth.css
.auth-container {
  padding: 20px;
  background-color: #f0f0f0;
}

// Component
<div className="auth-container">
```

### 3. Missing Mock Data
❌ **Wrong:**
```jsx
// Component tries to fetch real API during prototyping
useEffect(() => {
  fetch('/api/users').then(...)
}, []);
```

✅ **Correct:**
```jsx
// Use mock data first
import mockUsers from '../data/mockAuth.json';

const users = mockUsers.users;
```

### 4. Stale Documentation
❌ **Wrong:**
- Add 3 new components, don't update README
- Change mock data schema, don't update README

✅ **Correct:**
- Update README in same commit as code changes
- Keep backend requirements up to date

---

## 🧪 Testing & Validation

### Before Committing Feature Work
- [ ] Run `npm run dev` - no errors
- [ ] Navigate to feature route - page loads
- [ ] Test user interactions - buttons work, forms submit, etc.
- [ ] Check console - no React warnings/errors
- [ ] Review feature README - up to date
- [ ] Mock data supports all UI states

### Code Review Checklist
- [ ] Code is in correct feature folder
- [ ] Styles are in `styles/` folder (not inline)
- [ ] Mock data exists and is realistic
- [ ] Components have clear names (PascalCase)
- [ ] Hooks have clear names (useCamelCase)
- [ ] README documents new components/hooks/flows
- [ ] No hardcoded secrets or credentials
- [ ] No console.log debugging statements left in code

---

## 🎨 Naming Conventions

| Type | Convention | Example |
|------|-----------|---------|
| Components | PascalCase | `LoginForm.jsx`, `StatCard.jsx` |
| Hooks | camelCase with `use` prefix | `useAuth.js`, `useBilling.js` |
| Types | camelCase with `Types` suffix | `authTypes.js`, `billingTypes.js` |
| Mock files | `mock` + PascalCase | `mockAuth.json`, `mockBilling.json` |
| Styles | kebab-case | `auth.css`, `billing-dashboard.css` |
| Folders | lowercase | `components/`, `auth/`, `billing/` |

---

## 🔐 Security Considerations

### DO NOT Commit
- ❌ Real API keys or secrets
- ❌ Actual user data
- ❌ Database credentials
- ❌ Environment files with real values (`.env`, `.env.production`)

### Safe to Commit
- ✅ `.env.example` with placeholder values
- ✅ Mock data with fake information
- ✅ Public configuration
- ✅ Sample/demo credentials (clearly marked as fake)

---

## 📊 Feature Completion Definition

A feature is complete when:
1. **Functional**: All UI interactions work with mock data
2. **Styled**: CSS applied, looks good in browser
3. **Documented**: README is comprehensive and up to date
4. **Isolated**: Code is in proper feature folders
5. **Mockable**: No dependencies on real backend
6. **Demoable**: PM can show it to client in browser
7. **Handoff-ready**: Backend requirements clearly documented

---

## 🤝 Collaboration Flow

### PM → Coding Agent → Developer Handoff

**PM Phase (Mock-Driven Prototyping):**
1. PM works with agent to build UI with mock data
2. PM demos to client, gets approvals
3. Feature READMEs document required backend APIs

**Developer Handoff:**
1. PM provides approved frontend code
2. Developer reads feature READMEs for API requirements
3. Developer builds backend endpoints matching documented shapes
4. Developer swaps mock data hooks with real API calls
5. Integration testing and deployment

**Key handoff artifacts:**
- Approved UI components
- Mock data schemas (become API response shapes)
- Feature README backend requirements (become API specs)

---

## 🆘 Getting Help

### Setup/Configuration Issues
1. Check `PM_QUICKSTART.md` troubleshooting section
2. Try clean install: `rm -rf node_modules && npm install`
3. Check Node.js/Python versions match prerequisites

### Coding Agent Not Following Rules
1. Re-share `CLAUDE.md` with the agent
2. Be more specific in your prompts (mention feature folder)
3. Reference this CONTRIBUTING.md for examples

### Architecture Questions
1. Check existing features (`auth`, `billing`, `llms`) as examples
2. Reference `docs/FRONTEND_AGENT_WORKFLOW.md`
3. Ask: "Is this truly shared, or feature-specific?"

### When to Escalate to Dev Team
- Backend integration questions
- Infrastructure/deployment setup
- Database schema design
- Security concerns
- Performance optimization

---

## 📚 Additional Resources

- **Project Overview**: `readme.md`
- **PM Guide**: `PM_QUICKSTART.md`
- **Agent Rules**: `CLAUDE.md`
- **Handoff Context**: `docs/PM_HANDOFF.md`
- **Environment Setup**: `docs/ENVIRONMENTS.md`

---

**Questions? Check the docs first, then ask!** 🚀
