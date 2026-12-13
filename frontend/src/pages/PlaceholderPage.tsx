import { Link } from 'react-router';

/** Shown for screens that are on the way, so navigation works end to end in the meantime. */
export function PlaceholderPage({ title, description }: { title: string; description: string }) {
  return (
    <div className="pagehead-wrap">
      <div className="pagehead rise">
        <div>
          <h1>{title}</h1>
          <p>{description}</p>
        </div>
      </div>
      <div className="panel glass state rise" style={{ ['--i' as string]: 1 }}>
        <h2>Coming in the next update</h2>
        <p className="muted">This screen is being built. The API for it is already in place.</p>
        <Link to="/" className="btn">
          Back to dashboard
        </Link>
      </div>
    </div>
  );
}
