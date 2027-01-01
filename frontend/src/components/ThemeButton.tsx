import { useTheme } from '../theme/useTheme';
import { Icon } from './Icon';

const labels = { system: 'System', light: 'Light', dark: 'Dark' } as const;
const icons = { system: 'monitor', light: 'sun', dark: 'moon' } as const;

/** Cycles System → Light → Dark. */
export function ThemeButton() {
  const { theme, cycleTheme } = useTheme();
  const label = `Appearance: ${labels[theme]}. Click to change.`;
  return (
    <button type="button" className="icon-btn" onClick={cycleTheme} aria-label={label} title={label}>
      <Icon name={icons[theme]} />
    </button>
  );
}
