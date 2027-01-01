import { Icon } from './Icon';

export function Brand({ compact = false }: { compact?: boolean }) {
  return (
    <span className="brand">
      <span className="brand-mark">
        <Icon name="check" />
      </span>
      <span className={compact ? 'brand-name compact' : 'brand-name'}>Taskora</span>
    </span>
  );
}
