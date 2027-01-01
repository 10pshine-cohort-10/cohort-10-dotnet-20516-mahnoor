import { Link } from 'react-router';

export function NotFoundPage() {
  return (
    <div className="panel glass state" style={{ maxWidth: 520, margin: '10vh auto' }}>
      <h1 style={{ fontSize: 32 }}>Page not found</h1>
      <p className="muted">The page you asked for does not exist or has moved.</p>
      <Link to="/" className="btn btn-primary">
        Go to dashboard
      </Link>
    </div>
  );
}
