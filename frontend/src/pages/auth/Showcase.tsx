import { useEffect, useState } from 'react';
import { Icon } from '../../components/Icon';

const rows = [
  { title: 'Fix login redirect', priority: 'Critical', who: 'SA', color: '#C2410C' },
  { title: 'Write unit tests for TaskService', priority: 'High', who: 'BA', color: '#7C3AED' },
  { title: 'Design empty states', priority: 'Medium', who: 'HJ', color: '#0369A1' },
  { title: 'Update API docs', priority: 'Low', who: 'UT', color: '#BE185D' },
  { title: 'Plan sprint review', priority: 'Medium', who: 'AK', color: '#0D8F80' },
];

const reducedMotion = () => window.matchMedia?.('(prefers-reduced-motion: reduce)').matches ?? false;

/** Decorative preview beside the sign-in form: tasks tick off one by one, then the list starts again. */
export function Showcase() {
  const [step, setStep] = useState(1);

  useEffect(() => {
    if (reducedMotion()) return;
    const timer = window.setInterval(() => {
      if (!document.hidden) setStep((s) => (s >= rows.length + 2 ? 1 : s + 1));
    }, 1900);
    return () => window.clearInterval(timer);
  }, []);

  const done = Math.min(step, rows.length);
  const resetting = step > rows.length + 1;

  return (
    <div className="showcase" aria-hidden="true">
      <div className="showcase-copy rise" style={{ ['--i' as string]: 2 }}>
        <h2>
          Plan it. Assign it.
          <br />
          <span>Get it done.</span>
        </h2>
        <p>One place for your team's tasks, from the first idea to the last tick.</p>
      </div>
      <div className={resetting ? 'window fade' : 'window'}>
        <div className="window-top">
          <i />
          <i />
          <i />
          <span>Today · Sprint 4</span>
        </div>
        <div className="window-head">
          <b>
            {done} of {rows.length} done
          </b>
          <span className="window-bar">
            <em style={{ width: `${(done * 100) / rows.length}%` }} />
          </span>
        </div>
        {rows.map((row, index) => (
          <div key={row.title} className={index < done ? 'window-row done' : 'window-row'}>
            <span className="tick">
              <Icon name="check" />
            </span>
            <span className="title">{row.title}</span>
            <span className={`chip p-${row.priority}`}>{row.priority}</span>
            <span className="avatar" style={{ background: row.color }}>
              {row.who}
            </span>
          </div>
        ))}
      </div>
      <div className={step >= 2 && step < 5 ? 'showcase-note on' : 'showcase-note'}>
        <span className="avatar" style={{ background: '#7C3AED' }}>
          BA
        </span>
        <span>
          <b>Bilal assigned you a task</b>
          <small>Review pull request · High</small>
        </span>
      </div>
    </div>
  );
}
