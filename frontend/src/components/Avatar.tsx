import { initials } from '../lib/format';

const colors = ['#4F46E5', '#C2410C', '#7C3AED', '#0369A1', '#0D8F80', '#BE185D'];

export function Avatar({ id, name, size = 32 }: { id: number; name: string; size?: number }) {
  return (
    <span
      className="avatar"
      style={{ background: colors[id % colors.length], width: size, height: size, fontSize: size * 0.36 }}
      aria-hidden="true"
    >
      {initials(name)}
    </span>
  );
}
