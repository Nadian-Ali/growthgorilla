import { useEffect, useState } from "react";
import { BrowserRouter, Link, Navigate, Route, Routes } from "react-router-dom";
import Placeholder from "./features/auth/components/Placeholder";
import BillingPlaceholder from "./features/billing/components/Placeholder";
import LlmsPlaceholder from "./features/llms/components/Placeholder";

function App() {
  const [status, setStatus] = useState("");
  const appName = import.meta.env.VITE_APP_NAME || "GrowthGorilla";
  const apiBaseUrl = (import.meta.env.VITE_API_BASE_URL || "").replace(/\/$/, "");

  useEffect(() => {
    const healthUrl = apiBaseUrl ? `${apiBaseUrl}/health` : "/health";

    fetch(healthUrl)
      .then(res => res.json())
      .then(data => setStatus(data.message))
      .catch(() => setStatus("Backend not available"));
  }, [apiBaseUrl]);

  return (
    <BrowserRouter>
      <div style={{ padding: 24, maxWidth: 980, margin: "0 auto" }}>
        <header>
          <h1>{appName} Frontend Workspace</h1>
          <p>Backend status: {status || "Checking..."}</p>
          <nav style={{ display: "flex", gap: 12, marginTop: 12 }}>
            <Link to="/auth">Auth</Link>
            <Link to="/billing">Billing</Link>
            <Link to="/llms">LLMs</Link>
          </nav>
        </header>

        <main style={{ marginTop: 20 }}>
          <Routes>
            <Route path="/" element={<Navigate to="/auth" replace />} />
            <Route path="/auth" element={<Placeholder />} />
            <Route path="/billing" element={<BillingPlaceholder />} />
            <Route path="/llms" element={<LlmsPlaceholder />} />
          </Routes>
        </main>
      </div>
    </BrowserRouter>
  );
}

export default App;
